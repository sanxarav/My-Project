# Music Streaming Platform

A modern, full-featured music streaming application built with React, TypeScript, and Supabase. This platform offers personalized music discovery, social features, and a comprehensive music library management system.

## Features

### 🎵 Core Music Features
- **Music Streaming**: High-quality audio playback with queue management
- **Personalized Recommendations**: AI-driven music suggestions based on user preferences
- **Recently Played**: Track and display listening history
- **Trending Music**: Discover popular and featured tracks
- **New Releases**: Stay updated with the latest music

### 👤 User Experience
- **User Authentication**: Secure login/signup with email verification
- **User Profiles**: Customizable profiles with preferences
- **Onboarding**: Guided setup for new users
- **Dark/Light Theme**: Responsive theme switching
- **Mobile Responsive**: Optimized for all device sizes

### 📚 Music Library
- **Personal Library**: Organize favorite songs, albums, and playlists
- **Liked Songs**: Save and manage favorite tracks
- **Playlists**: Create and manage custom playlists
- **Albums & Artists**: Browse comprehensive music catalog
- **Search**: Advanced search functionality across all content

### 🌐 Social Features
- **Community**: Connect with other music lovers
- **Public Playlists**: Share and discover community playlists
- **Artist Profiles**: Follow favorite artists

### ⚙️ Advanced Features
- **Admin Panel**: Content management and user administration
- **Settings**: Comprehensive user preferences and controls
- **Language Support**: Multi-language music filtering
- **Mood-based Discovery**: Find music based on current mood

## Tech Stack

### Frontend
- **React 18** - Modern React with hooks and context
- **TypeScript** - Type-safe development
- **Vite** - Fast build tool and development server
- **Tailwind CSS** - Utility-first CSS framework
- **shadcn/ui** - High-quality UI components
- **Radix UI** - Accessible component primitives

### Backend & Database
- **Supabase** - Backend-as-a-Service with PostgreSQL
- **Real-time subscriptions** - Live data updates
- **Row Level Security** - Secure data access

### State Management & Data Fetching
- **TanStack Query** - Server state management
- **React Context** - Global state management
- **React Hook Form** - Form handling with validation

### UI/UX Libraries
- **Lucide React** - Beautiful icons
- **Recharts** - Data visualization
- **Embla Carousel** - Touch-friendly carousels
- **Sonner** - Toast notifications
- **next-themes** - Theme management

## Getting Started

### Prerequisites
- Node.js 18+ 
- npm or yarn or bun
- Supabase account

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd music-streaming-platform
   ```

2. **Install dependencies**
   ```bash
   npm install
   # or
   yarn install
   # or
   bun install
   ```

3. **Environment Setup**
   
   Create a `.env` file in the root directory:
   ```env
   VITE_SUPABASE_PROJECT_ID=your_project_id
   VITE_SUPABASE_PUBLISHABLE_KEY=your_publishable_key
   VITE_SUPABASE_URL=your_supabase_url
   ```

4. **Start the development server**
   ```bash
   npm run dev
   # or
   yarn dev
   # or
   bun dev
   ```

   The application will be available at `http://localhost:3000`

### Build for Production

```bash
npm run build
npm run preview
```

## Project Structure

```
src/
├── components/          # Reusable UI components
│   ├── ui/             # shadcn/ui components
│   └── ...             # Custom components
├── contexts/           # React context providers
├── hooks/              # Custom React hooks
├── integrations/       # External service integrations
├── lib/                # Utility functions
├── pages/              # Application pages/routes
└── assets/             # Static assets
```

## Key Components

- **AuthContext**: Manages user authentication state
- **ThemeContext**: Handles dark/light theme switching
- **MusicPlayerContext**: Controls music playback and queue
- **ProtectedRoute**: Route protection for authenticated users
- **Layout**: Main application layout wrapper

## Available Scripts

- `npm run dev` - Start development server
- `npm run build` - Build for production
- `npm run build:dev` - Build in development mode
- `npm run lint` - Run ESLint
- `npm run preview` - Preview production build

## Database Schema

The application uses Supabase with the following main tables:
- `users` - User profiles and authentication
- `songs` - Music tracks with metadata
- `albums` - Album information
- `artists` - Artist profiles
- `playlists` - User-created playlists
- `listening_history` - User listening data
- `user_preferences` - Personalization settings

## Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For support and questions, please open an issue in the repository or contact the development team.