#!/bin/bash

# Build the Docker image
docker build -t agroconect-web:latest .

# Initialize Docker Swarm if not already initialized
if [ -z "$(docker info | grep Swarm)" ]; then
    docker swarm init
fi

# Label the nodes for specific roles
NODES=$(docker node ls -q)
declare -a NODE_ARRAY=($NODES)

# Label nodes (assuming 5 worker nodes)
docker node update --label-add type=frontend ${NODE_ARRAY[0]}
docker node update --label-add type=frontend ${NODE_ARRAY[1]}
docker node update --label-add type=backend ${NODE_ARRAY[2]}
docker node update --label-add type=backend ${NODE_ARRAY[3]}
docker node update --label-add type=database ${NODE_ARRAY[4]}

# Deploy the stack
docker stack deploy -c docker-stack.yml agroconect

# Show service status
echo "Deployment completed. Checking services status:"
docker service ls