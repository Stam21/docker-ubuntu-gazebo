#!/bin/bash

set -e

docker build -t ubuntu24-vnc:latest -f Dockerfile.ubuntu24.04 .

docker build -t robotics:latest -f Dockerfile.robotics_tools .

echo "=== Build Complete! ==="
echo "Run your complete environment with:"
echo "docker run --device /dev/dri -p 8080:80 -p 5900:5900 robotics:latest"