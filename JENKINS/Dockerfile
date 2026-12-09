FROM jenkins/inbound-agent:latest-jdk17

USER root
RUN apt-get update && \
    apt-get install -y --no-install-recommends python3 python3-pip python3-venv git curl && \
    curl -fsSL https://docker.com | sh && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

USER jenkins
