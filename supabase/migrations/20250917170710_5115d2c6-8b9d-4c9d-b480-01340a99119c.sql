-- Allow public viewing of basic profile information for public playlist creators
CREATE POLICY "Public profile info is viewable by everyone" 
ON public.profiles 
FOR SELECT 
USING (true);

-- Drop the restrictive policy that only allows users to see their own profile
DROP POLICY "Users can view their own profile" ON public.profiles;