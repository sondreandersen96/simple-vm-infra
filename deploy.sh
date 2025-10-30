set -e

echo "Pulling latest code"
git pull

echo "Starting containers with Docker Compose"
docker compose up -d

echo "Deployment complete! 🚀"

