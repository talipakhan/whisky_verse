-- SQL Script to set all whiskies as published
-- This script updates all existing whiskies to have is_published = true
-- Run this in Supabase SQL Editor or psql

-- Update all whiskies to be published
UPDATE whiskies
SET
  is_published = true,
  updated_at = now()
WHERE is_published = false OR is_published IS NULL;

-- Verify the update
SELECT
  COUNT(*) as total_whiskies,
  SUM(CASE WHEN is_published = true THEN 1 ELSE 0 END) as published_count,
  SUM(CASE WHEN is_published = false THEN 1 ELSE 0 END) as draft_count,
  SUM(CASE WHEN is_published IS NULL THEN 1 ELSE 0 END) as null_count
FROM whiskies;

-- Show sample of updated records
SELECT id, name, is_published, updated_at
FROM whiskies
ORDER BY updated_at DESC
LIMIT 10;
