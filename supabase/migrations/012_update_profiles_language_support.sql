-- Update profiles table to support all 4 languages (tr, en, ru, bg)
-- This aligns with app_settings.default_language and i18n configuration

-- Remove old constraint if exists
ALTER TABLE public.profiles
  DROP CONSTRAINT IF EXISTS profiles_language_check;

-- Add new constraint with all supported languages
ALTER TABLE public.profiles
  ADD CONSTRAINT profiles_language_check
  CHECK (language IN ('tr', 'en', 'ru', 'bg'));

-- Update any existing NULL language values to default 'tr'
UPDATE public.profiles
SET language = 'tr'
WHERE language IS NULL;

-- Set language column to NOT NULL with default 'tr'
ALTER TABLE public.profiles
  ALTER COLUMN language SET DEFAULT 'tr',
  ALTER COLUMN language SET NOT NULL;

-- Add comment for documentation
COMMENT ON COLUMN public.profiles.language IS 'User preferred language: tr (Turkish), en (English), ru (Russian), bg (Bulgarian)';
