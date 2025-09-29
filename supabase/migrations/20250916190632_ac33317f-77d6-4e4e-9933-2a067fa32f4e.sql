-- Add user limits validation functions

-- Function to check playlist song limits (100 songs max per playlist)
CREATE OR REPLACE FUNCTION public.check_playlist_song_limit()
RETURNS TRIGGER AS $$
BEGIN
  -- Check if adding this song would exceed the 100 song limit
  IF (SELECT COUNT(*) FROM playlist_songs WHERE playlist_id = NEW.playlist_id) >= 100 THEN
    RAISE EXCEPTION 'Playlist cannot have more than 100 songs';
  END IF;
  
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Function to check like limits for authenticated users
CREATE OR REPLACE FUNCTION public.check_like_limits()
RETURNS TRIGGER AS $$
DECLARE
  current_count INTEGER;
  max_limit INTEGER;
BEGIN
  -- Set limits based on likeable_type
  CASE NEW.likeable_type
    WHEN 'song' THEN max_limit := 200;
    WHEN 'playlist' THEN max_limit := 50;
    WHEN 'album' THEN max_limit := 30;
    WHEN 'artist' THEN max_limit := 20;
    ELSE RETURN NEW; -- No limit for other types
  END CASE;
  
  -- Check current count for this user and type
  SELECT COUNT(*) INTO current_count
  FROM likes 
  WHERE user_id = NEW.user_id AND likeable_type = NEW.likeable_type;
  
  -- Enforce the limit
  IF current_count >= max_limit THEN
    RAISE EXCEPTION 'You can only like up to % %s', max_limit, NEW.likeable_type || 's';
  END IF;
  
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Create triggers to enforce limits
CREATE TRIGGER playlist_song_limit_trigger
  BEFORE INSERT ON playlist_songs
  FOR EACH ROW
  EXECUTE FUNCTION check_playlist_song_limit();

CREATE TRIGGER like_limit_trigger
  BEFORE INSERT ON likes
  FOR EACH ROW
  EXECUTE FUNCTION check_like_limits();