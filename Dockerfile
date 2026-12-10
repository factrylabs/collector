FROM alpine:3

# Install curl, jq and su-exec

RUN apk add --no-cache curl jq su-exec

# The collector runs as this unprivileged user. The entrypoint starts as root
# only to fix ownership of volumes created by older root images, then drops to it.

RUN adduser -D -u 10001 factry

# Copy the script into the container

COPY ./scripts/entrypoint.sh /entrypoint.sh

# Create the working directory and the directory the entrypoint downloads
# the collector binary to

RUN mkdir -p /var/opt/factry /opt/factry \
    && chown factry:factry /var/opt/factry /opt/factry

WORKDIR /var/opt/factry

# Set the entrypoint

ENTRYPOINT ["/entrypoint.sh"]
