-- Add policy to allow viewing like counts for public display
CREATE POLICY "Anyone can view likes for counting" 
ON public.likes 
FOR SELECT 
USING (true);