# Containerfile
# author: melon

# image base
FROM debian:trixie-slim

# necessary and useful tools
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    git pkg-config bear make cmake ninja-build python3 bash curl \
    gcc-arm-none-eabi binutils-arm-none-eabi libnewlib-arm-none-eabi \
    gdb-multiarch openocd ca-certificates \
    clangd clang-format \
    ripgrep && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

WORKDIR /workspace

CMD ["/bin/bash"]
