FROM alpine:latest

WORKDIR /tools

RUN apk add --no-cache \
    curl \
    wget \
    bash \
    jq \
    netcat-openbsd

# Copy attacker scripts
COPY scripts/ ./

RUN chmod +x *.sh

CMD ["/bin/bash"]
