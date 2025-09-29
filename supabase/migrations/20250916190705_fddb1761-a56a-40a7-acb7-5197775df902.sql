-- Fix security warnings by setting search_path for functions

-- Update playlist song limit function with proper search_path
CREATE OR REPLACE FUNCTION public.check_playlist_song_limit()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
  -- Check if adding this song would exceed the 100 song limit
  IF (SELECT COUNT(*) FROM playlist_songs WHERE playlist_id = NEW.playlist_id) >= 100 THEN
    RAISE EXCEPTION 'Playlist cannot have more than 100 songs';
  END IF;
  
  RETURN NEW;
END;
$$;

-- Update like limits function with proper search_path
CREATE OR REPLACE FUNCTION public.check_like_limits()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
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
$$;