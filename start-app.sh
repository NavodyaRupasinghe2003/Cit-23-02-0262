#!/bin/bash
echo "Starting To-Do App..."
docker run -d \
  --name todo-app \
  --network todo-net \
  -p 5000:5000 \
  -v todo-data:/data \
  --restart unless-stopped \
  todo-app
echo "App is running at http://localhost:5000"
