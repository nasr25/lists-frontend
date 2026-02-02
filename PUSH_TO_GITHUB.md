# How to Push Vue.js Frontend to GitHub

## Create a new repository on GitHub first, then use these commands:

Example repository: https://github.com/nasr25/vuejs-oracle-frontend.git

## Steps to Push

1. Download the `vuejs-frontend` folder from this chat

2. Open Command Prompt or Terminal and navigate to the folder:
```bash
cd path/to/vuejs-frontend
```

3. Initialize git and push:
```bash
# Initialize git repository
git init

# Configure git (use your actual email)
git config user.name "Nasser"
git config user.email "your-email@example.com"

# Add all files
git add .

# Commit
git commit -m "Initial commit: Vue.js frontend for Oracle data display"

# Rename branch to main
git branch -M main

# Add remote repository (replace with your actual repo URL)
git remote add origin https://github.com/nasr25/vuejs-oracle-frontend.git

# Push to GitHub
git push -u origin main
```

## Before Pushing - Customization

1. **Add Your Logo:**
   - Replace `src/assets/logo.svg` with your company logo
   - Supported formats: PNG, SVG, JPG
   - Recommended size: 200x200px

2. **Update API URL:**
   - Edit `.env.production`
   - Change `VUE_APP_API_URL` to your production API URL

## Files That Will Be Pushed

✅ src/components/Header.vue
✅ src/components/DataTable.vue
✅ src/App.vue
✅ src/main.js
✅ src/assets/logo.svg
✅ public/index.html
✅ package.json
✅ vue.config.js
✅ babel.config.js
✅ .env (development config)
✅ .env.production
✅ README.md
✅ install.bat

## Files That Will NOT Be Pushed

❌ node_modules/ (if uncommented in .gitignore)
❌ dist/ (build output)
❌ .env.local

## After Pushing

To clone and use on another machine:
```bash
git clone https://github.com/nasr25/vuejs-oracle-frontend.git
cd vuejs-oracle-frontend

# Install dependencies
npm install

# Run development server
npm run serve

# Or build for production
npm run build
```

## Building for Production

Before deploying to Windows Server:
```bash
# Update .env.production with your API URL
npm run build

# The dist/ folder contains the production files
# Copy contents of dist/ to your IIS website folder
```

## Note About node_modules

Currently configured to ALLOW pushing node_modules for easier deployment.

To exclude node_modules:
1. Edit `.gitignore`
2. Uncomment: `# node_modules`
3. Make it: `node_modules`
