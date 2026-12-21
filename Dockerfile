FROM ubuntu:22.04

# Build dependencies for Open5GS (meson-based C project).
RUN apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y \
    build-essential meson ninja-build pkg-config git \
    libssl-dev libtins-dev libidn11-dev libsctp-dev \
    libmongoc-dev libbson-dev libyaml-dev libnghttp2-dev \
    libmicrohttpd-dev libcurl4-gnutls-dev libnghttp2-dev \
    libtalloc-dev libgnutls28-dev && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /src
COPY . /src
RUN meson setup build && ninja -C build
CMD ["/bin/bash"]
