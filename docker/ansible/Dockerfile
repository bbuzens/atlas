FROM python:3.14.10-slim
ARG ANSIBLE_CORE_VERSION=2.22.1
RUN apt-get update \
    && apt-get install -y --no-install-recommends openssh-client \
    && rm -rf /var/lib/apt/lists/* \
    && pip install --no-cache-dir "ansible-core==${ANSIBLE_CORE_VERSION}" \
    && useradd -m -u 1000 ansible
COPY conf/ansible.cfg /etc/ansible/ansible.cfg
USER ansible
WORKDIR /var/opt/ansible
CMD ["ansible", "--version"]
