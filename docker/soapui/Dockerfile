FROM eclipse-temurin:21-jre-alpine-3.24
ARG SOAPUI_VERSION=5.7.2
RUN wget -q -O /tmp/soapui.tar.gz \
       "https://dl.eviware.com/soapuios/${SOAPUI_VERSION}/SoapUI-${SOAPUI_VERSION}-linux-bin.tar.gz" \
    && tar -xzf /tmp/soapui.tar.gz -C /opt \
    && rm /tmp/soapui.tar.gz \
    && adduser -D -u 1000 tester
ENV PATH="${PATH}:/opt/SoapUI-${SOAPUI_VERSION}/bin"
USER tester
WORKDIR /var/opt/soapui
CMD ["testrunner.sh"]
