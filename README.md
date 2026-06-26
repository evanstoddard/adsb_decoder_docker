# adsb-decoder-docker

Dockerized [readsb](https://github.com/wiedehopf/readsb) ADS-B decoder. Reads from a software-defined radio (SDR) dongle and exposes decoded aircraft data over TCP.

## Requirements

- Docker and Docker Compose
- An SDR dongle (RTL-SDR by default; BladeRF, HackRF, and LimeSDR also supported)

## Quick start

```sh
docker compose up -d
```

This builds readsb with RTL-SDR support and starts the decoder. Your dongle must be plugged in before starting.

## Ports

| Port  | Protocol | Description               |
|-------|----------|---------------------------|
| 30002 | TCP      | Raw output                |
| 30003 | TCP      | SBS / BaseStation output  |
| 30005 | TCP      | Beast binary output       |

## Configuration

### Changing the SDR driver

Edit `docker-compose.yml` to compile in the drivers you need and set the runtime device type:

```yaml
services:
  decoder:
    build:
      args:
        READSB_MAKE_FLAGS: "RTLSDR=yes BLADERF=yes"
    environment:
      DEVICE_TYPE: bladerf   # rtlsdr | bladerf | hackrf | limesdr
```

Then rebuild:

```sh
docker compose up -d --build
```

### Narrowing USB passthrough

By default all USB devices are passed through (`/dev/bus/usb`). To restrict access to a specific dongle, find its bus/device address (`lsusb`) and update the `devices` entry:

```yaml
devices:
  - /dev/bus/usb/001/003:/dev/bus/usb/001/003
```

### Extra readsb flags

Any arguments appended to `docker compose run` (or added to `command:` in the compose file) are forwarded directly to readsb.

## Connecting downstream tools

Point any ADS-B consumer (tar1090, fr24feed, FlightAware feeder, etc.) at the host IP on port **30005** (Beast) or **30003** (SBS).
