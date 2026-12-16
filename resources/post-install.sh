#!/bin/bash

# docker compose est fourni par le paquet docker-compose-plugin (même dépôt et même version que docker-ce).
# Le binaire autonome docker-compose v2.0.1 précédemment installé utilisait l'API Docker 1.41,
# refusée par Docker Engine 29.0 à 29.2 (version minimale d'API 1.44).
COMPOSE_PLUGIN=/usr/libexec/docker/cli-plugins/docker-compose

sudo rm -f /usr/local/bin/docker-compose
sudo rm -f /usr/bin/docker-compose

if [ -x "$COMPOSE_PLUGIN" ]; then
    echo "Utilisation de docker compose fourni par docker-compose-plugin : $($COMPOSE_PLUGIN version)"
    sudo ln -s "$COMPOSE_PLUGIN" /usr/bin/docker-compose
else
    echo "docker-compose-plugin introuvable, téléchargement de la dernière version de docker compose"
    arch=$(uname -m)
    if [ "$arch" == "armv7l" ]; then
        arch=armv7
    fi
    sudo curl -fL "https://github.com/docker/compose/releases/latest/download/docker-compose-linux-${arch}" -o /usr/local/bin/docker-compose
    sudo chmod +x /usr/local/bin/docker-compose
    sudo ln -s /usr/local/bin/docker-compose /usr/bin/docker-compose
fi
