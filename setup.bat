@echo off
echo Setting up Ghana Post MCP Server...
echo.

echo Installing dependencies...
npm install

echo.
echo Building TypeScript...
npm run build

echo.
echo Testing server...
npm run test

echo.
echo Setup complete!
echo.
echo To start the server in development mode: npm run dev
echo To start the server in production mode: npm run start
echo.
echo Next steps:
echo 1. Configure Claude Desktop with the path to dist/index.js
echo 2. Restart Claude Desktop
echo 3. Test with: "Look up GPS address GA-554-3608"
echo.
pause
