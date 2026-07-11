#!/bin/bash

docker_configs="/srv/docker/config"
docker_update="docker compose pull &&"

# Update system
echo "  == [update.sh] Base system is being updated >>"
(sudo dnf update --refresh -y)
echo "  << [update.sh] Base system is upgraded =="

# Update pihole
echo "  == [update.sh] Pi-hole is being updated >>"
(sudo pihole -up)
echo "  << [update.sh] Pi-hole is upgraded =="


# Update docker containers
if [ ! -e "$docker_configs" ]; then
        echo "  == [update.sh] Docker config path does not exixst. >>"
        echo "  << Exiting... =="
        exit 1
fi

echo "  == [update.sh] Begining update >>"

for config in "$docker_configs"/*; do
        if [ -d "$config" ]; then
                if [ -f "$config/docker-compose.yml" ]; then
                        echo "  >> [update.sh] Updating $config >>"
                        (cd "$config" && docker compose pull && docker compose up -d)
                        echo "  >> [update.sh] Updated succesfully >>"
                fi
        fi
done

echo "  << [update.sh] All containers up to date =="

# Reboot system
if [ $# -eq 1 -a "$1" = "-r" ]; then
	echo "  == Rebooting system >>"
	(sudo systemctl reboot)
fi

