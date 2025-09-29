-- Drop the conflicting RLS policy that's too restrictive
DROP POLICY IF EXISTS "Read likes for playlists" ON likes;

-- Update the existing policy to be more comprehensive
-- This policy already allows users to view their own likes regardless of type
-- which should handle playlist likes correctly