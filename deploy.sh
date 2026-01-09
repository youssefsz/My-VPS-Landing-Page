#!/bin/bash
# ============================================
# Zero Downtime Deployment Script for Landing Page
# ============================================

# 0. Update Sitemap Date
echo "📅 Updating sitemap.xml date..."
CURRENT_DATE=$(date +%Y-%m-%d)
sed -i "s|<lastmod>.*</lastmod>|<lastmod>$CURRENT_DATE</lastmod>|g" sitemap.xml

# 1. Determine which container is currently running
IS_BLUE_RUNNING=$(docker ps --format '{{.Names}}' | grep -w "landing-page-blue")

if [ -n "$IS_BLUE_RUNNING" ]; then
  TARGET="landing-green"
  TARGET_CONTAINER="landing-page-green"
  CURRENT="landing-blue"
  CURRENT_CONTAINER="landing-page-blue"
else
  TARGET="landing-blue"
  TARGET_CONTAINER="landing-page-blue"
  CURRENT="landing-green"
  CURRENT_CONTAINER="landing-page-green"
fi

echo "🚀 Starting Zero Downtime Deployment..."
echo "📍 Current active instance: ${CURRENT:-None}"
echo "🎯 Deploying to: $TARGET"

# 2. Build and start the target container
printf "📦 \e[33mBuilding and starting $TARGET...\e[0m\n"
docker compose up -d --build $TARGET

# 3. Wait for the health check to pass
echo "🏥 Waiting for health check to pass..."
ATTEMPTS=0
MAX_ATTEMPTS=30 # 30 * 2s = 1 minute max wait

while [ $ATTEMPTS -lt $MAX_ATTEMPTS ]; do
  HEALTH=$(docker inspect --format='{{.State.Health.Status}}' $TARGET_CONTAINER 2>/dev/null)
  
  if [ "$HEALTH" == "healthy" ]; then
    echo "✅ Success! $TARGET is healthy and receiving traffic."
    break
  fi
  
  if [ "$HEALTH" == "unhealthy" ]; then
    echo "❌ Deployment Failed: $TARGET is unhealthy."
    docker logs --tail 20 $TARGET_CONTAINER
    echo "Stopping unhealthy container..."
    docker compose stop $TARGET
    exit 1
  fi
  
  echo "⏳ Status: $HEALTH... ($((ATTEMPTS+1))/$MAX_ATTEMPTS)"
  sleep 2
  ATTEMPTS=$((ATTEMPTS+1))
done

if [ $ATTEMPTS -eq $MAX_ATTEMPTS ]; then
  echo "❌ Timeout waiting for health check."
  docker compose stop $TARGET
  exit 1
fi

# 4. Stop the old container
if [ -n "$(docker ps -q -f name=$CURRENT_CONTAINER)" ]; then
  echo "🛑 Stopping old instance ($CURRENT)..."
  docker compose stop $CURRENT
fi

echo "✨ Deployment Complete Successfully!"
echo "🌍 Service is running on $TARGET."
