-- Fix security warning by setting search_path for the new functions
ALTER FUNCTION public.update_song_play_count() SET search_path = public;
ALTER FUNCTION public.update_song_play_count_on_delete() SET search_path = public;