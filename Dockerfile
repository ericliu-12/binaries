FROM --platform=linux/amd64 ubuntu:22.04
ENV DEBIAN_FRONTEND=noninteractive
RUN apt update && apt install -y \
    python3-pip gdb gcc-multilib libc6-i386 \
    && pip3 install pwntools \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /pwn
