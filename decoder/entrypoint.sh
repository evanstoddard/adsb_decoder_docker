#!/bin/sh
set -e

exec readsb \
    --device-type="${DEVICE_TYPE}" \
    --net \
    --net-ro-port=30002 \
    --net-sbs-port=30003 \
    --net-bo-port=30005 \
    --quiet \
    "$@"
