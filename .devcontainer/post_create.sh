#!/bin/bash

# DevContainer Post-Create Script for ToonFormat
echo "🚀 Running post-create setup..."

# Set executable permissions for this script
chmod +x .devcontainer/post_create.sh

# Add safe directory for git (mandatory security requirement)
git config --global --add safe.directory /workspaces/toon-dotnet

# Trust the .NET developer certificates for HTTPS
dotnet dev-certs https --trust 2>/dev/null || true

# Restore NuGet packages
echo "📦 Restoring NuGet packages..."
dotnet restore

# Build the solution to verify setup
echo "🔨 Building solution..."
dotnet build --no-restore

echo "✅ Post-create setup completed!"
echo ""
echo "📋 Quick Start:"
echo "   • Run tests: dotnet test"
echo "   • Build: dotnet build"
echo "   • Generate specs: ./specgen.sh"