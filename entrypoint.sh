#!/usr/bin/env bash

echo "Starting trigger test in ${ENVIRONMENT}"

# Ensure PROFILE is set
if [[ -z "$PROFILE" ]]; then
  echo "PROFILE environment variable is not set."
  exit 1
fi

case "$PROFILE" in
  populateDb)
    echo "Running DB curl..."
    curl -X GET "https://phi-etl-fera-backend.${ENVIRONMENT}.cdp-int.defra.cloud/populateDb"
    ;;
  
  updatePest)
    echo "Running updatePests curl..."
    curl -X GET "https://phi-etl-fera-backend.${ENVIRONMENT}.cdp-int.defra.cloud/updatePest"
    ;;
  
  updatePlant)
    echo "Running updatePlant curl..."
    curl -X GET "https://phi-etl-fera-backend.${ENVIRONMENT}.cdp-int.defra.cloud/updatePlant"
    ;;
  
  *)
    echo "Unknown PROFILE: $PROFILE ensure you set one of populateDb, updatePest or updatePlant"
    exit 1
    ;;
esac


exit 0
