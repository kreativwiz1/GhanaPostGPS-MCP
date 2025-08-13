@echo off
echo Testing Ghana Post MCP Server...
echo.

echo Building project...
call npm run build

echo.
echo Test 1: List available tools
echo {"jsonrpc": "2.0", "id": 1, "method": "tools/list", "params": {}} | node dist/index.js

echo.
echo Test 2: Validate GPS code format
echo {"jsonrpc": "2.0", "id": 2, "method": "tools/call", "params": {"name": "validate_gps_code", "arguments": {"gps_code": "GA-554-3608"}}} | node dist/index.js

echo.
echo Test 3: Lookup GPS address
echo {"jsonrpc": "2.0", "id": 3, "method": "tools/call", "params": {"name": "lookup_gps_address", "arguments": {"gps_code": "GA-554-3608"}}} | node dist/index.js

echo.
echo Testing complete!
pause
