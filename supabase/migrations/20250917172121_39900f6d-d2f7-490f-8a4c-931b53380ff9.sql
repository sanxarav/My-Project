-- Drop existing policies and recreate them properly
DROP POLICY IF EXISTS "Public playlists are viewable by everyone" ON public.playlists;
DROP POLICY IF EXISTS "Users can view their own playlists" ON public.playlists;
DROP POLICY IF EXISTS "View entries of public playlists" ON public.playlist_songs;
DROP POLICY IF EXISTS "Read likes for playlists" ON public.likes;

-- Recreate the policies without the IF NOT EXISTS clause
CREATE POLICY "Public playlists are viewable by everyone"
ON public.playlists
FOR SELECT
USING (is_public = true);

CREATE POLICY "Users can view their own playlists"
ON public.playlists
FOR SELECT
USING (auth.uid() = user_id);

CREATE POLICY "View entries of public playlists"
ON public.playlist_songs
FOR SELECT
USING (
  EXISTS (
    SELECT 1 FROM public.playlists p
    WHERE p.id = playlist_songs.playlist_id
      AND (p.is_public = true OR auth.uid() = p.user_id)
  )
);

CREATE POLICY "Read likes for playlists"
ON public.likes
FOR SELECT
USING (likeable_type = 'playlist');