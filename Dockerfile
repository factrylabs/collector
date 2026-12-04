FROM alpine:3

# Install curl and jq

RUN apk add --no-cache curl jq

# Run as an unprivileged user

RUN adduser -D -u 10001 factry

# Copy the script into the container

COPY ./scripts/entrypoint.sh /entrypoint.sh

# Create the working directory and the directory the entrypoint downloads
# the collector binary to

RUN mkdir -p /var/opt/factry /opt/factry \
    && chown factry:factry /var/opt/factry /opt/factry

WORKDIR /var/opt/factry

USER factry

# Set the entrypoint

ENTRYPOINT ["/entrypoint.sh"]
