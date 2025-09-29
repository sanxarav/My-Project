-- Ensure RLS is enabled on relevant tables
ALTER TABLE IF EXISTS public.playlists ENABLE ROW LEVEL SECURITY;
ALTER TABLE IF EXISTS public.playlist_songs ENABLE ROW LEVEL SECURITY;
ALTER TABLE IF EXISTS public.likes ENABLE ROW LEVEL SECURITY;

-- Allow anyone to view public playlists
CREATE POLICY IF NOT EXISTS "Public playlists are viewable by everyone"
ON public.playlists
FOR SELECT
USING (is_public = true);

-- Allow owners to view their own playlists as well
CREATE POLICY IF NOT EXISTS "Users can view their own playlists"
ON public.playlists
FOR SELECT
USING (auth.uid() = user_id);

-- Allow viewing playlist_songs for public playlists (and owners)
CREATE POLICY IF NOT EXISTS "View entries of public playlists"
ON public.playlist_songs
FOR SELECT
USING (
  EXISTS (
    SELECT 1 FROM public.playlists p
    WHERE p.id = playlist_songs.playlist_id
      AND (p.is_public = true OR auth.uid() = p.user_id)
  )
);

-- Allow reading likes for playlists so we can compute like counts
CREATE POLICY IF NOT EXISTS "Read likes for playlists"
ON public.likes
FOR SELECT
USING (likeable_type = 'playlist');