#!/bin/bash
echo "Preparing To-Do App..."
docker network create todo-net
docker volume create todo-data
docker build -t todo-app .
