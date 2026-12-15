# Containerfile
# author: melon

# image base
FROM debian:trixie-slim

# necessary and useful tools
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    make bear python3 \
    gcc-arm-none-eabi binutils-arm-none-eabi libnewlib-arm-none-eabi \
    gdb-multiarch openocd \
    clangd clang-format && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

WORKDIR /workspace

CMD ["/bin/bash"]
