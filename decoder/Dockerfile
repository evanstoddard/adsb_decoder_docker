FROM ubuntu:22.04 AS builder

ARG DEBIAN_FRONTEND=noninteractive
# Space-separated make flags controlling which SDR drivers are compiled in.
# Examples: "RTLSDR=yes", "RTLSDR=yes BLADERF=yes", "HACKRF=yes"
ARG READSB_MAKE_FLAGS=RTLSDR=yes

RUN apt-get update && apt-get install -y \
    build-essential \
    git \
    libncurses-dev \
    librtlsdr-dev \
    libusb-1.0-0-dev \
    libzstd-dev \
    pkg-config \
    zlib1g-dev \
    && rm -rf /var/lib/apt/lists/*

RUN git clone https://github.com/wiedehopf/readsb.git /src/readsb && \
    cd /src/readsb && \
    make ${READSB_MAKE_FLAGS} -j$(nproc)

# ── runtime image ──────────────────────────────────────────────────────────────
FROM ubuntu:22.04

ARG DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    librtlsdr0 \
    libusb-1.0-0 \
    && rm -rf /var/lib/apt/lists/*

COPY --from=builder /src/readsb/readsb /usr/local/bin/readsb
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

# Runtime device type — override with -e DEVICE_TYPE=bladerf etc.
# Must match a type supported by the compiled binary (see READSB_MAKE_FLAGS).
ENV DEVICE_TYPE=rtlsdr

# Beast output  : 30005  (tar1090, fr24feed)
# Raw output    : 30002
# SBS output    : 30003
EXPOSE 30002 30003 30005

ENTRYPOINT ["/entrypoint.sh"]
