#!/bin/bash

# Start backend server
cd server && node index.js > /tmp/backend.log 2>&1 &
BACKEND_PID=$!
echo "✓ Backend started (PID: $BACKEND_PID) on port 5000"

# Wait for backend to be ready
sleep 3

# Start Expo frontend (from root directory)
cd ..
npm run dev &
FRONTEND_PID=$!
echo "✓ Frontend started (PID: $FRONTEND_PID) on port 8081"

# Keep script running and wait for both processes
wait
