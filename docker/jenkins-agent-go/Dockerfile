ARG AGENT_VERSION=3391.va_37fa_a_305d6d-5
FROM jenkins/inbound-agent:${AGENT_VERSION}-jdk21

USER root

ARG GO_VERSION=1.27.4
ARG GO_SHA256=7226736c2339719cda28fbf3a54d71aa63bcefe376e98cef00034268dab24840

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        build-essential \
        ca-certificates \
        curl \
        git \
        pkg-config \
    && rm -rf /var/lib/apt/lists/*

RUN curl -fsSL -o /tmp/go.tgz \
        "https://go.dev/dl/go${GO_VERSION}.linux-amd64.tar.gz" \
    && echo "${GO_SHA256}  /tmp/go.tgz" | sha256sum -c - \
    && tar -xzf /tmp/go.tgz -C /usr/local \
    && rm /tmp/go.tgz

ENV PATH=/usr/local/go/bin:$PATH \
    GOPATH=/home/jenkins/go \
    GOTOOLCHAIN=local

RUN mkdir -p /home/jenkins/go \
    && chown -R jenkins:jenkins /home/jenkins

USER jenkins
