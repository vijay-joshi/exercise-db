# 🔮 ExerMap - Neural Anatomy Lab

**The cyberpunk muscle group explorer for fitness enthusiasts.**

An interactive, visually stunning web application that lets you explore human anatomy and discover targeted exercises. Built with Vue.js 3, featuring a neon cyberpunk aesthetic with glowing muscles, scanline effects, and real-time exercise data from the ExerciseDB API.

---

## ✨ Features

- 🎯 **Interactive Muscle Map** - Click on muscle groups to discover exercises
- 🎨 **Neon Cyberpunk Design** - Custom design system with glowing effects, grid backgrounds, and scanlines
- 💪 **1,500+ Exercises** - Comprehensive database with GIF demonstrations
- 📱 **Responsive Design** - Works beautifully on desktop and mobile
- ⚡ **Real-time Data** - Fetches exercises dynamically from ExerciseDB API
- 🎬 **Animated UI** - Smooth transitions, pulse effects, and staggered page loads

---

## 🎨 Design Features

### Typography
- **Orbitron** - Display font for headers (futuristic, geometric)
- **JetBrains Mono** - Monospace font for body text (lab data aesthetic)
- **Audiowide** - Accent font for muscle names (neon sign vibes)

### Color Palette
- **Lab Dark** (#0a0e27) - Primary background
- **Neon Cyan** (#00fff2) - Primary muscles, accents
- **Neon Magenta** (#ff006e) - Secondary muscles, highlights
- **Neon Purple** (#b026ff) - Equipment tags
- **Neon Blue** (#0066ff) - Gradient overlays

### Visual Effects
- Cyberpunk grid background pattern
- Radial gradient overlays
- Neon glow text shadows
- Scanline animations
- Pulse effects on active elements
- Custom glowing scrollbars

---

## 🚀 Quick Start

### Prerequisites
- Node.js 18+ or Bun
- The ExerciseDB API running (parent directory)

### Installation

1. **Install dependencies:**
   ```bash
   cd apps/muscle-explorer
   npm install
   ```

2. **Configure API endpoint:**

   Edit `.env` file:
   ```env
   VITE_API_BASE=http://localhost:3000/api/v1
   ```

3. **Start the API server** (from project root):
   ```bash
   cd ../..
   bun run dev
   ```

   The API should now be running on `http://localhost:3000`

4. **Start the frontend dev server** (in a new terminal):
   ```bash
   cd apps/muscle-explorer
   npm run dev
   ```

5. **Open your browser:**
   ```
   http://localhost:5173
   ```

---

## 🏗️ Project Structure

```
muscle-explorer/
├── src/
│   ├── components/
│   │   ├── MuscleMap.vue       # Interactive SVG body map
│   │   └── ExerciseGrid.vue    # Exercise display & modal
│   ├── App.vue                 # Main app component
│   ├── main.ts                 # Vue app entry point
│   └── style.css               # Global styles & design system
├── .env                        # Environment configuration
├── tailwind.config.js          # Tailwind + custom theme
├── vite.config.ts              # Vite configuration
└── package.json
```

---

## 🎮 Usage

1. **Select a Muscle Group** - Click on any muscle in the interactive body map
2. **Browse Exercises** - View exercises targeting that muscle in the right panel
3. **View Details** - Click any exercise card to see:
   - Animated GIF demonstration
   - Primary & secondary muscles
   - Required equipment
   - Step-by-step instructions

---

## 🛠️ Tech Stack

- **Vue.js 3** - Composition API with TypeScript
- **Vite** - Lightning-fast build tool
- **TailwindCSS** - Utility-first CSS (heavily customized)
- **ExerciseDB API** - 1,500+ exercise database
- **Custom CSS** - Neon effects, animations, cyberpunk aesthetic

---

## 🎨 Customization

### Changing Colors

Edit `src/style.css`:
```css
:root {
  --lab-dark: #0a0e27;
  --neon-cyan: #00fff2;
  --neon-magenta: #ff006e;
  /* ... */
}
```

### Modifying Animations

Edit `tailwind.config.js`:
```js
animation: {
  'pulse-neon': 'pulse-neon 2s cubic-bezier(0.4, 0, 0.6, 1) infinite',
  // Add your custom animations
}
```

### Adding More Muscles

Edit `src/components/MuscleMap.vue`:
```ts
const muscles = [
  { name: 'chest', label: 'Chest', cx: '200', cy: '180' },
  // Add more muscle groups with SVG coordinates
]
```

---

## 📦 Building for Production

```bash
npm run build
```

The optimized build will be in the `dist/` directory.

### Deploy to Vercel

```bash
# Install Vercel CLI
npm i -g vercel

# Deploy
vercel deploy --prod
```

**Note:** Make sure to configure the API base URL as an environment variable in your deployment platform.

---

## 🐛 Troubleshooting

### API Connection Issues

**Problem:** Exercises not loading

**Solution:**
1. Verify API is running: `curl http://localhost:3000/api/v1/muscles`
2. Check `.env` file has correct `VITE_API_BASE` URL
3. Ensure CORS is enabled on the API

### Styling Issues

**Problem:** Fonts not loading

**Solution:** Check your internet connection - fonts are loaded from Google Fonts CDN

**Problem:** Animations not working

**Solution:** Clear browser cache and hard reload (Cmd/Ctrl + Shift + R)

---

## 🤝 Contributing

This is part of the ExerciseDB ecosystem. Contributions welcome!

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Submit a pull request

---

## 📄 License

This project is part of the ExerciseDB API repository, licensed under AGPL-3.0.

---

## 🎯 Future Enhancements

- [ ] 3D body model (Three.js integration)
- [ ] Front/Back view toggle (fully functional)
- [ ] Exercise comparison mode
- [ ] Workout builder integration
- [ ] Save favorite exercises
- [ ] User authentication
- [ ] Progress tracking
- [ ] Mobile app (React Native port)
- [ ] Dark/Light theme toggle
- [ ] Accessibility improvements (WCAG AA)

---

## 🙏 Acknowledgments

- **ExerciseDB API** - Exercise data and GIF demonstrations
- **Google Fonts** - Orbitron, JetBrains Mono, Audiowide
- **Vue.js Team** - Amazing framework
- **TailwindCSS** - Utility-first CSS framework

---

## 📧 Contact

For questions or feedback, open an issue in the main repository.

---

**Built with 💙 and ⚡ by the ExerciseDB team**
