FROM ubuntu:22.04


ENV DEBIAN_FRONTEND=noninteractive


RUN apt-get update || true && \
    apt-get update && \
    apt-get install -y \
    curl \
    bash \
    python3 \
    python3-pip \
    git \
    sudo \
    && rm -rf /var/lib/apt/lists/*


RUN useradd -m -s /bin/bash openclaw
USER openclaw
WORKDIR /home/openclaw

CMD ["/bin/bash"]