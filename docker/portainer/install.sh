#!/bin/bash

PORTAINER_CONTAINER="portainer"
PORTAINER_NETWORK="portainer_network"
PORTAINER_VOLUME="portainer_data"

PORTAINER_IMAGE="portainer/portainer-ce:2.33.1" # :latest

# generate a new secret key
SECRET_AGENT=$(openssl rand -base64 48 | tr -dc 'A-Za-z0-9' | head -c 32)

# colors
GREEN='\033[0;32m'
NC='\033[0m' # no color

# check if container already exists
if docker ps -a --format '{{.Names}}' | grep -q "^${PORTAINER_CONTAINER}$"; then
    echo -e "${GREEN}Stopping container ${PORTAINER_CONTAINER} ...${NC}"
    docker stop "$PORTAINER_CONTAINER"
    echo -e "${GREEN}Deleting container ${PORTAINER_CONTAINER} ...${NC}"
    docker rm "$PORTAINER_CONTAINER"
fi

echo -e "${GREEN}Removing current image ...${NC}"
docker image rm "$PORTAINER_IMAGE"

echo -e "${GREEN}Download new version ...${NC}"
docker pull "$PORTAINER_IMAGE"

# relaunch new version
echo -e "${GREEN}Deploy new version ...${NC}"
docker run -d \
    -p 9443:9443 \
    --name "$PORTAINER_CONTAINER" \
    --network="$PORTAINER_NETWORK" \
    --restart unless-stopped \
    -e SECRET_AGENT="$SECRET_AGENT" \
    -v /var/run/docker.sock:/var/run/docker.sock \
    -v "$PORTAINER_VOLUME":/data \
    "$PORTAINER_IMAGE"

echo -e "${GREEN}New agent secret :${NC}"
echo "$SECRET_AGENT"
