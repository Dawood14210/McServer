#!/bin/bash

echo "Starting Tailscale..."
sudo tailscale up || true

echo "Starting Minecraft (Paper) server..."
cd /workspaces/McServer

screen -dmS minecraft java -Xms2G -Xmx4G -jar server.jar nogui

echo "Done."
echo "Use: screen -r minecraft"

