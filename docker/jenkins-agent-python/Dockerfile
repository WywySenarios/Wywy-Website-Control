ARG AGENT_VERSION=3391.va_37fa_a_305d6d-5
FROM jenkins/inbound-agent:${AGENT_VERSION}-jdk21

USER root

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        build-essential \
        ca-certificates \
        curl \
        git \
        python-is-python3 \
        python3 \
        python3-dev \
        python3-pip \
        python3-venv \
    && rm -rf /var/lib/apt/lists/*

USER jenkins
