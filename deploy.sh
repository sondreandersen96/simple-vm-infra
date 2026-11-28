#!/usr/bin/env sh
set -eu

echo "Pulling latest code"
git pull --ff-only

echo "Pulling declared container images"
docker compose pull

echo "Starting containers with Docker Compose"
docker compose up -d --remove-orphans

echo "Deployment complete! 🚀"
