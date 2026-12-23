# This agent is intended for E2E tests on dotfiles repos.
ARG AGENT_VERSION=3391.va_37fa_a_305d6d-5
ARG DEBIAN_VERSION=13.8

FROM jenkins/inbound-agent:${AGENT_VERSION}-jdk21 AS agent

FROM debian:${DEBIAN_VERSION}

RUN apt-get update \
    && apt-get install -y \
        ca-certificates \
        curl \
        git

RUN groupadd --gid 1000 jenkins \
    && useradd --create-home --uid 1000 --gid 1000 --shell /bin/bash jenkins \
    && mkdir -p /home/jenkins/agent \
    && chown -R jenkins:jenkins /home/jenkins

COPY --from=agent --chown=jenkins:jenkins /opt/java/openjdk /opt/java/openjdk
COPY --from=agent --chown=jenkins:jenkins /usr/local/bin/jenkins-agent /usr/local/bin/jenkins-agent
COPY --from=agent --chown=jenkins:jenkins /usr/share/jenkins/agent.jar /usr/share/jenkins/agent.jar

RUN ln -s /usr/share/jenkins/agent.jar /usr/share/jenkins/slave.jar

ENV JAVA_HOME=/opt/java/openjdk \
    PATH=/opt/java/openjdk/bin:$PATH \
    LANG=C.UTF-8 \
    AGENT_WORKDIR=/home/jenkins/agent

USER jenkins
WORKDIR /home/jenkins/agent
ENTRYPOINT ["/usr/local/bin/jenkins-agent"]
