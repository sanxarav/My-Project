-- Create listening_history table to track user's played songs
CREATE TABLE public.listening_history (
  id UUID NOT NULL DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID NOT NULL,
  song_id UUID NOT NULL,
  played_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now(),
  created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now()
);

-- Enable Row Level Security
ALTER TABLE public.listening_history ENABLE ROW LEVEL SECURITY;

-- Create policies for listening history
CREATE POLICY "Users can view their own listening history" 
ON public.listening_history 
FOR SELECT 
USING (auth.uid() = user_id);

CREATE POLICY "Users can insert their own listening history" 
ON public.listening_history 
FOR INSERT 
WITH CHECK (auth.uid() = user_id);

-- Create index for better performance
CREATE INDEX idx_listening_history_user_played_at ON public.listening_history(user_id, played_at DESC);
CREATE INDEX idx_listening_history_song_id ON public.listening_history(song_id);

-- Add unique index to prevent duplicate entries within same minute
CREATE UNIQUE INDEX idx_listening_history_unique_play ON public.listening_history(user_id, song_id, date_trunc('minute', played_at));