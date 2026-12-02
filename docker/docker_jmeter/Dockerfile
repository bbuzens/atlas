FROM eclipse-temurin:21-jre-alpine-3.24
ARG JMETER_VERSION=5.6.3
ARG JMETER_URL=https://archive.apache.org/dist/jmeter/binaries
ENV JMETER_HOME=/opt/apache-jmeter-${JMETER_VERSION}
ENV PATH="${PATH}:${JMETER_HOME}/bin"
RUN wget -q -O /tmp/jmeter.tgz "${JMETER_URL}/apache-jmeter-${JMETER_VERSION}.tgz" \
    && tar -xzf /tmp/jmeter.tgz -C /opt \
    && rm /tmp/jmeter.tgz \
    && adduser -D -u 1000 tester
COPY --chmod=755 launch_jmeter.sh ${JMETER_HOME}/bin/
USER tester
WORKDIR /var/opt/apache-jmeter
ENTRYPOINT ["launch_jmeter.sh"]
CMD ["-n", "-t", "scripts/tst.jmx", "-l", "results/results.jtl", "-j", "results/jmeter.log", "-e", "-o", "results/rapport"]
