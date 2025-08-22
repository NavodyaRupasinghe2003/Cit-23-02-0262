#!/bin/bash
echo "Removing To-Do App..."
docker stop todo-app
docker rm todo-app
docker rmi todo-app
docker volume rm todo-data
docker network rm todo-net
