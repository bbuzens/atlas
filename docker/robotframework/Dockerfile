FROM python:3.14.10-slim
ARG ROBOT_VERSION=7.5.1
ARG SSHLIBRARY_VERSION=3.8.0
RUN apt-get update \
    && apt-get install -y --no-install-recommends openssh-client \
    && rm -rf /var/lib/apt/lists/* \
    && pip install --no-cache-dir \
       "robotframework==${ROBOT_VERSION}" \
       "robotframework-sshlibrary==${SSHLIBRARY_VERSION}" \
       "pyyaml==6.0.4" \
    && useradd -m -u 1000 tester
USER tester
WORKDIR /var/opt/robotframework
CMD ["robot", "--version"]
