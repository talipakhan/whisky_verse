-- Add is_published column to whiskies table for publication status
-- This allows admins to control which whiskies are visible to users

-- Add the is_published column (default to true for existing records)
ALTER TABLE public.whiskies
ADD COLUMN IF NOT EXISTS is_published BOOLEAN DEFAULT true NOT NULL;

-- Add index for better query performance
CREATE INDEX IF NOT EXISTS idx_whiskies_published ON public.whiskies(is_published);

-- Add index for combined queries (published + other filters)
CREATE INDEX IF NOT EXISTS idx_whiskies_published_created ON public.whiskies(is_published, created_at DESC);

-- Comment on the column
COMMENT ON COLUMN public.whiskies.is_published IS 'Controls whether the whisky is visible to users (published) or hidden (draft)';

-- Update RLS policies to ensure only published whiskies are visible to non-admin users
-- Drop old policy if exists
DROP POLICY IF EXISTS "Whiskies are viewable by everyone" ON public.whiskies;

-- Create new policy that filters by is_published for non-admins
CREATE POLICY "Published whiskies are viewable by everyone" ON public.whiskies
  FOR SELECT
  TO public
  USING (
    is_published = true
    OR
    EXISTS (
      SELECT 1 FROM public.profiles
      WHERE profiles.id = auth.uid()
      AND profiles.role = 'admin'
    )
  );

-- Admins can see all whiskies (published and unpublished)
-- This is already handled in the policy above
