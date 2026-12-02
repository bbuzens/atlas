FROM postman/newman:6.1.3-alpine
COPY --chmod=755 launch_postman_collections.sh /opt/
WORKDIR /var/opt/newman
ENTRYPOINT ["/opt/launch_postman_collections.sh"]
