FROM ubuntu:26.04
RUN apt-get update \
    && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
        gcc libc6-dev gcc-riscv64-linux-gnu make bc flex bison xz-utils curl ca-certificates \
    && rm -rf /var/lib/apt/lists/*
