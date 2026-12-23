ARG AGENT_VERSION=3391.va_37fa_a_305d6d-5
FROM jenkins/inbound-agent:${AGENT_VERSION}-jdk21

USER root

ARG NODE_VERSION=26.14.0
ARG NODE_SHA256=9d71dc178e15eb59247e7acfc863b1ad501d0c8feffbec81ff775d43cfb0e8f1

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        ca-certificates \
        curl \
        git \
        libatomic1 \
        xz-utils \
    && rm -rf /var/lib/apt/lists/*

RUN curl -fsSL -o /tmp/node.tar.xz \
        "https://nodejs.org/dist/v${NODE_VERSION}/node-v${NODE_VERSION}-linux-x64.tar.xz" \
    && echo "${NODE_SHA256}  /tmp/node.tar.xz" | sha256sum -c - \
    && tar -xJf /tmp/node.tar.xz -C /usr/local --strip-components=1 \
    && rm /tmp/node.tar.xz

# Keep global installs inside the agent's home directory.
ENV NPM_CONFIG_PREFIX=/home/jenkins/.npm-global \
    PATH=/home/jenkins/.npm-global/bin:$PATH

RUN mkdir -p /home/jenkins/.npm-global \
    && chown -R jenkins:jenkins /home/jenkins

USER jenkins
