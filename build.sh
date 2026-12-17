#!/bin/sh
# Gera dist/s3-storage.oxid usando só o Docker.
set -eu
cd "$(dirname "$0")"
docker build --output type=local,dest=dist .
echo "Pacote: dist/s3-storage.oxid"
