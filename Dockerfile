FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

# Install curl, Node.js 24.x, and system dependencies
RUN apt-get update && \
    apt-get install -y curl software-properties-common && \
    curl -fsSL https://deb.nodesource.com/setup_24.x | bash - && \
    apt-get install -y nodejs && \
    node -v && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Install lemonade
RUN add-apt-repository ppa:lemonade-team/stable && \
    apt-get update && \
    apt-get install -y lemonade-server && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Install openclaw globally
RUN npm install -g openclaw@latest

# Install Jupyter
RUN apt-get update && \
    apt-get install -y python3-pip && \
    pip3 install --break-system-packages jupyter && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Set runtime directory for lemonade
RUN mkdir -p /tmp/runtime && chmod 700 /tmp/runtime
ENV XDG_RUNTIME_DIR=/tmp/runtime

# Start lemonade server and download model
RUN lemond & \
    sleep 2 && \
    lemonade load Qwen3.5-9B-GGUF

# Set working directory
WORKDIR /workspace

# Bash entrypoint for interactive use
ENTRYPOINT ["/bin/bash"]
