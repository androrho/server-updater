#!/bin/bash

docker_configs="/srv/docker/config"
docker_update="docker compose pull &&"

# Update pihole
echo "  == [update.sh] Pi-hole is being updated >>"
(sudo pihole -up)
echo "  << [update.sh] Pi-hole is upgraded =="


# Update docker containers
if [ ! -e "$docker_configs" ]; then
        echo "Docker config path does not exixst"
        echo "Exiting..."
        exit 1
fi

echo "  ***Begining update***"
echo ""

for config in "$docker_configs"/*; do
        if [ -d "$config" ]; then
                if [ -f "$config/docker-compose.yml" ]; then
                        echo "============================================================================"
                        echo "  **Updating $config**"
                        echo "============================================================================"
                        (cd "$config" && docker compose pull && docker compose up -d)
                        echo ""
                        echo "  **Updated succesfully**"
                        echo ""
                        echo ""
                fi
        fi
done

echo ""
echo "  ***All containers up to date***"

