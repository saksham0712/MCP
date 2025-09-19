#!/usr/bin/env pwsh

# MCP Server Startup Script
Write-Host "🚀 Starting MCP Server..." -ForegroundColor Green

# Check if Node.js is installed
try {
    $nodeVersion = node --version
    Write-Host "✅ Node.js version: $nodeVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ Node.js not found. Please install Node.js first." -ForegroundColor Red
    exit 1
}

# Check if dependencies are installed
if (!(Test-Path "node_modules")) {
    Write-Host "📦 Installing dependencies..." -ForegroundColor Yellow
    npm install
}

# Kill any existing server on port 3000
$existingProcess = Get-Process -Name node -ErrorAction SilentlyContinue | 
    Where-Object { (netstat -ano | findstr ":3000") -match $_.Id }
if ($existingProcess) {
    Write-Host "🔄 Stopping existing server on port 3000..." -ForegroundColor Yellow
    Stop-Process -Id $existingProcess.Id -Force
    Start-Sleep -Seconds 2
}

# Start the MCP server
Write-Host "🌟 Starting MCP Server on port 3000..." -ForegroundColor Cyan
Write-Host "Health check: http://localhost:3000/health" -ForegroundColor Cyan
Write-Host "Test interface: file:///$PWD/test-interface.html" -ForegroundColor Cyan
Write-Host ""
Write-Host "Press Ctrl+C to stop the server" -ForegroundColor Yellow
Write-Host "===========================================" -ForegroundColor Green

try {
    node server.js
} catch {
    Write-Host "❌ Failed to start MCP server: $_" -ForegroundColor Red
    exit 1
}