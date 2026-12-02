FROM python:3.14.10-alpine
ARG PYTEST_VERSION=9.2.0
RUN pip install --no-cache-dir "pytest==${PYTEST_VERSION}" \
    && adduser -D -u 1000 tester
USER tester
WORKDIR /var/opt/pytest
CMD ["pytest", "--version"]
