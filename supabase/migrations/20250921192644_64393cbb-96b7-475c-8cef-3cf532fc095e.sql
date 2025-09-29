-- Create popup_messages table for admin-managed popup messages
CREATE TABLE public.popup_messages (
  id UUID NOT NULL DEFAULT gen_random_uuid() PRIMARY KEY,
  title TEXT NOT NULL,
  description TEXT NOT NULL,
  thumbnail_url TEXT,
  thumbnail_style TEXT DEFAULT 'circle' CHECK (thumbnail_style IN ('circle', '16:9')),
  message_type TEXT DEFAULT 'normal' CHECK (message_type IN ('greeting', 'warning', 'normal')),
  is_active BOOLEAN DEFAULT false,
  show_once BOOLEAN DEFAULT true,
  created_by UUID,
  created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now(),
  updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now()
);

-- Create popup_views table to track which users have seen which popups
CREATE TABLE public.popup_views (
  id UUID NOT NULL DEFAULT gen_random_uuid() PRIMARY KEY,
  popup_id UUID NOT NULL REFERENCES public.popup_messages(id) ON DELETE CASCADE,
  user_id UUID, -- nullable for guest users
  session_id TEXT, -- for tracking guest users
  viewed_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now(),
  UNIQUE(popup_id, user_id),
  UNIQUE(popup_id, session_id)
);

-- Enable RLS
ALTER TABLE public.popup_messages ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.popup_views ENABLE ROW LEVEL SECURITY;

-- RLS Policies for popup_messages
CREATE POLICY "Anyone can view active popup messages"
ON public.popup_messages
FOR SELECT
USING (is_active = true);

CREATE POLICY "Only admins can manage popup messages"
ON public.popup_messages
FOR ALL
USING (is_admin());

-- RLS Policies for popup_views
CREATE POLICY "Users can insert their own popup views"
ON public.popup_views
FOR INSERT
WITH CHECK (auth.uid() = user_id OR auth.uid() IS NULL);

CREATE POLICY "Users can view their own popup views"
ON public.popup_views
FOR SELECT
USING (auth.uid() = user_id OR auth.uid() IS NULL);

CREATE POLICY "Admins can view all popup views"
ON public.popup_views
FOR SELECT
USING (is_admin());

-- Create trigger for updated_at
CREATE TRIGGER update_popup_messages_updated_at
BEFORE UPDATE ON public.popup_messages
FOR EACH ROW
EXECUTE FUNCTION public.update_updated_at_column();