# Dockerfile: devops-docker-demo
FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive
SHELL ["/bin/bash", "-o", "pipefail", "-c"]

# Install basic linux utilities useful for learning
RUN apt-get update \
 && apt-get install -y --no-install-recommends \
    ca-certificates \
    curl \
    wget \
    git \
    iproute2 \
    net-tools \
    procps \
    sudo \
    vim \
    less \
    tree \
    htop \
    gnupg \
    tzdata \
    dnsutils \
    iputils-ping \
    nano \
 && rm -rf /var/lib/apt/lists/*

# Create non-root user
ARG USER=dev
ARG UID=1000
ARG GID=1000
RUN groupadd -g ${GID} ${USER} || true \
 && useradd -m -u ${UID} -g ${GID} -s /bin/bash ${USER} \
 && echo "${USER} ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/${USER} \
 && chmod 0440 /etc/sudoers.d/${USER}

WORKDIR /home/${USER}
COPY show-commands.sh /home/${USER}/show-commands.sh
RUN chown ${UID}:${GID} /home/${USER}/show-commands.sh && chmod +x /home/${USER}/show-commands.sh

USER ${USER}
ENV HOME=/home/${USER}

CMD ["/bin/bash"]
