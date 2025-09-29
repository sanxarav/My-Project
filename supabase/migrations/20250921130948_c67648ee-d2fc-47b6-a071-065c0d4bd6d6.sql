-- Create function to update song play counts based on listening history (for inserts)
CREATE OR REPLACE FUNCTION public.update_song_play_count()
RETURNS TRIGGER AS $$
BEGIN
  -- Update the play_count in songs table based on listening_history count
  UPDATE songs 
  SET play_count = (
    SELECT COUNT(*) 
    FROM listening_history 
    WHERE song_id = NEW.song_id
  )
  WHERE id = NEW.song_id;
  
  RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- Create function to update song play counts based on listening history (for deletes)
CREATE OR REPLACE FUNCTION public.update_song_play_count_on_delete()
RETURNS TRIGGER AS $$
BEGIN
  -- Update the play_count in songs table based on listening_history count
  UPDATE songs 
  SET play_count = (
    SELECT COUNT(*) 
    FROM listening_history 
    WHERE song_id = OLD.song_id
  )
  WHERE id = OLD.song_id;
  
  RETURN OLD;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- Create trigger to automatically update play counts when listening history changes
DROP TRIGGER IF EXISTS update_play_count_trigger ON listening_history;
CREATE TRIGGER update_play_count_trigger
AFTER INSERT ON listening_history
FOR EACH ROW
EXECUTE FUNCTION public.update_song_play_count();

-- Create trigger for deletions to keep counts accurate
DROP TRIGGER IF EXISTS update_play_count_on_delete_trigger ON listening_history;
CREATE TRIGGER update_play_count_on_delete_trigger
AFTER DELETE ON listening_history
FOR EACH ROW
EXECUTE FUNCTION public.update_song_play_count_on_delete();

-- Update existing play counts for all songs based on current listening history
UPDATE songs 
SET play_count = (
  SELECT COUNT(*) 
  FROM listening_history 
  WHERE song_id = songs.id
);