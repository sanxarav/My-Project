-- Add lyrics and LRC data to songs table
ALTER TABLE public.songs ADD COLUMN lyrics TEXT;
ALTER TABLE public.songs ADD COLUMN lrc_data TEXT;

-- Update songs table to ensure all existing songs have slugs
UPDATE public.songs SET slug = generate_unique_slug(title, 'songs') WHERE slug IS NULL OR slug = '';

-- Do the same for other tables that might need slugs
UPDATE public.albums SET slug = generate_unique_slug(title, 'albums') WHERE slug IS NULL OR slug = '';
UPDATE public.artists SET slug = generate_unique_slug(name, 'artists') WHERE slug IS NULL OR slug = '';
UPDATE public.playlists SET slug = generate_unique_slug(title, 'playlists') WHERE slug IS NULL OR slug = '';