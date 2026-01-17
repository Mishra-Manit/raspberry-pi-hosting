#!/bin/bash

# Configuration
PROJECT_DIR="/home/manitmishra/scribe-backend"
SERVICES="scribe-web scribe-worker"

echo "========================================"
echo "🚀 Starting Deployment: Scribe Backend"
echo "========================================"

# 1. Stop services
echo "🔴 Stopping services..."
sudo systemctl stop $SERVICES

# 2. Pull code
echo "⬇️  Pulling latest code..."
cd $PROJECT_DIR
git pull origin main

# 3. Update dependencies
echo "📦 Checking for dependency updates..."
source venv/bin/activate
pip install -r requirements.txt

# 4. Restart services
echo "🟢 Restarting services..."
sudo systemctl start $SERVICES

# 5. Wait and Check
echo "⏳ Waiting 5 seconds for startup..."
sleep 5
echo "✅ Deployment Complete. Checking Status:"
sudo systemctl status $SERVICES --no-pager