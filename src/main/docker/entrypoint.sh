#!/bin/bash

# Check if the container is running
if [ "$(docker ps -q -f name=kobofe-nginx-1)" == "" ]; then
    # If not, start the container
    docker run --network=irexforsah_default -d --name kobofe-nginx-1 nginx
fi

# Wait for the container to be up and running
while [ "$(docker ps -q -f status=running -f name=kobofe-nginx-1)" == "" ]; do
  echo "Waiting for kobofe-nginx-1 container to be running..."
  sleep 1
done

docker network connect irexforsah_default kobofe-nginx-1

exec "$@"
