# Building Web Version of Traders Playground

## Quick Build Command

If Flutter is in your PATH, simply run:

```bash
flutter build web --web-renderer=html
```

## Using the Build Script

1. Double-click `build_web.bat` in the project root
2. The script will automatically find Flutter and build the web version

## Manual Build Steps

### Step 1: Navigate to Project Directory
```bash
cd "C:\Users\mkfun\Desktop\New folder\tradersplayground"
```

### Step 2: Build Web Version
```bash
flutter build web --web-renderer=html
```

**Note:** We use `--web-renderer=html` to avoid CanvasKit dependencies and ensure faster loading.

### Step 3: Find Build Output
After building, your web files will be in:
```
build\web\
```

## Serving the Web App Locally

### Option 1: Using Python (if installed)
```bash
cd build\web
python -m http.server 8000
```
Then open: http://localhost:8000

### Option 2: Using Node.js http-server
```bash
npm install -g http-server
cd build\web
http-server -p 8000
```

### Option 3: Using Flutter's Built-in Server
```bash
flutter run -d chrome --web-renderer=html
```

## Deployment Options

### GitHub Pages
1. Build the web version
2. Copy contents of `build\web` to your repository
3. Enable GitHub Pages in repository settings

### Netlify
1. Build the web version
2. Drag and drop the `build\web` folder to Netlify
3. Or connect your Git repository

### Firebase Hosting
```bash
firebase init hosting
firebase deploy --only hosting
```

### Vercel
1. Install Vercel CLI: `npm i -g vercel`
2. Navigate to `build\web`
3. Run: `vercel`

## Build Configuration

The web build uses:
- **Renderer:** HTML (faster, no external dependencies)
- **Optimization:** Enabled by default
- **Base URL:** Configured in `web/index.html`

## Troubleshooting

### Flutter Not Found
1. Add Flutter to your PATH:
   - Find your Flutter installation (usually `C:\src\flutter` or `%LOCALAPPDATA%\flutter`)
   - Add `\bin` folder to your PATH environment variable
   - Restart your terminal

### Build Errors
- Make sure all dependencies are installed: `flutter pub get`
- Check Flutter version: `flutter --version`
- Clean build: `flutter clean && flutter build web --web-renderer=html`

### Web App Not Loading
- Make sure you're serving from a web server (not just opening the HTML file)
- Check browser console for errors
- Try using `--web-renderer=html` flag if using CanvasKit

## Production Build

For production, you can optimize further:

```bash
flutter build web --web-renderer=html --release
```

This creates a minified, optimized build in `build\web`.


