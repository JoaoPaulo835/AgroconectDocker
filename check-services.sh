#!/bin/bash
echo "Services status:"
docker service ls

echo -e "\nContainers distribution:"
docker service ps agroconect_web
docker service ps agroconect_nginx
docker service ps agroconect_db

echo -e "\nNode labels:"
docker node ls -q | while read node; do
    echo "Node $node:"
    docker node inspect $node --format '{{ .Spec.Labels }}'
done