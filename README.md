# Vue.js Frontend for Oracle Data Display

A Vue.js 3 application to display data from Oracle Database through Node.js API.

## Features

- Clean and modern UI design
- Green header with logo
- Responsive data table
- Status badges with color coding
- Loading and error states
- Auto-refresh functionality
- Mobile-responsive design

## Prerequisites

- Node.js (v14 or higher)
- npm or yarn
- Running Node.js Oracle API backend

## Installation

1. Clone the repository:
```bash
git clone <your-repo-url>
cd vuejs-frontend
```

2. Install dependencies:
```bash
npm install
```

3. Configure environment variables:
- Update `.env` for development
- Update `.env.production` for production

```env
VUE_APP_API_URL=http://localhost:3000
```

4. Add your logo:
- Replace `src/assets/logo.png` with your company logo
- Recommended size: 200x200px or similar aspect ratio

## Running the Application

Development mode:
```bash
npm run serve
```

The application will be available at `http://localhost:8080`

## Building for Production

```bash
npm run build
```

The built files will be in the `dist` directory.

## Deployment on Windows Server IIS

1. Build the project:
```bash
npm run build
```

2. Copy the `dist` folder contents to IIS website directory

3. Create a `web.config` file in the dist directory:

```xml
<?xml version="1.0" encoding="UTF-8"?>
<configuration>
  <system.webServer>
    <rewrite>
      <rules>
        <rule name="Handle History Mode and custom 404/403" stopProcessing="true">
          <match url="(.*)" />
          <conditions logicalGrouping="MatchAll">
            <add input="{REQUEST_FILENAME}" matchType="IsFile" negate="true" />
            <add input="{REQUEST_FILENAME}" matchType="IsDirectory" negate="true" />
          </conditions>
          <action type="Rewrite" url="/" />
        </rule>
      </rules>
    </rewrite>
  </system.webServer>
</configuration>
```

4. Update `.env.production` with your production API URL

5. Restart IIS

## Project Structure

```
vuejs-frontend/
├── public/
│   └── index.html
├── src/
│   ├── assets/
│   │   └── logo.png
│   ├── components/
│   │   ├── Header.vue
│   │   └── DataTable.vue
│   ├── App.vue
│   └── main.js
├── .env
├── .env.production
├── babel.config.js
├── package.json
├── vue.config.js
└── README.md
```

## Customization

### Change Header Color
Edit `src/components/Header.vue` and modify the gradient:
```css
background: linear-gradient(135deg, #2ecc71 0%, #27ae60 100%);
```

### Change Status Badge Colors
Edit `src/components/DataTable.vue` and modify the status classes:
```css
.status-success {
  background: #d4edda;
  color: #155724;
}
```

### Modify Status Logic
Update the `getStatusClass` method in `DataTable.vue` to match your status values.

## API Integration

The frontend expects the API to return data in this format:

```json
{
  "success": true,
  "count": 10,
  "data": [
    {
      "NAME": "Item 1",
      "STATUS": "Active"
    }
  ]
}
```

Make sure your Node.js API follows this structure.

## Browser Support

- Chrome (latest)
- Firefox (latest)
- Safari (latest)
- Edge (latest)

## Troubleshooting

### CORS Error
Make sure the Node.js API has CORS enabled and the frontend URL is whitelisted.

### API Connection Error
- Verify the API URL in `.env` is correct
- Check if the Node.js API is running
- Verify firewall settings on the server

### Build Errors
- Delete `node_modules` and reinstall: `npm install`
- Clear npm cache: `npm cache clean --force`

## License

ISC
