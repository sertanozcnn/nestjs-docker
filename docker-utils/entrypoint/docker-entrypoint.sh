#!/bin/bash
set -e

if [ "$NPM_INSTALL" = "ENABLE" ]; then
  echo "Running npm install..."
  npm install
fi

if [ "$TYPEORM_MIGRATION" = "ENABLE" ]; then
  echo "Checking TypeORM migrations..."
  if npm run | grep -q "typeorm"; then
    echo "Running TypeORM migrations..."
    npm run typeorm migration:run
  else
    echo "TypeORM script not found, skipping migrations..."
  fi
fi

exec "$@"
