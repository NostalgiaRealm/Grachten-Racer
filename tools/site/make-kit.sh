#!/bin/bash
# Sends the release and the install script to the web server, for the first time only.
set -euo pipefail
cd "$(dirname "$0")/../.."
host=${GAME_HOST:-Debian}; kit=grachtenracer-install
(cd tools/site && sha256sum grachtenracer.conf install-on-server.sh card/* > SHA256SUMS)
ssh "$host" "mkdir -p ~/$kit/grachtenracer"
rsync -rt --delete --exclude=grachtenracer tools/site/ "$host:$kit/"
GAME_PATH="$(ssh "$host" 'echo $HOME')/$kit/grachtenracer" tools/deploy-website.sh
echo "Run once on the server: sudo bash ~/$kit/install-on-server.sh"
