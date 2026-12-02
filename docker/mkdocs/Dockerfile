FROM python:3.14.10-alpine
ARG MKDOCS_VERSION=1.6.1
RUN pip install --no-cache-dir "mkdocs==${MKDOCS_VERSION}" \
    && adduser -D -u 1000 writer
USER writer
WORKDIR /var/opt/mkdocs
CMD ["mkdocs", "--version"]
