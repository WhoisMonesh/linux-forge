FROM ubuntu:24.04

ARG LF_VERSION=0.8.1
ARG LF_COMMIT=dev
ARG LF_CHANNEL=main
ARG LF_BUILT_AT=""
ARG HTTP_PROXY=""
ARG HTTPS_PROXY=""
ARG LF_CURL_INSECURE=0

LABEL com.linux-forge.managed="true" \
      org.opencontainers.image.title="linux-forge lab node" \
      org.opencontainers.image.version="${LF_VERSION}" \
      org.opencontainers.image.revision="${LF_COMMIT}" \
      org.opencontainers.image.source="https://github.com/WhoisMonesh/linux-forge"

ENV DEBIAN_FRONTEND=noninteractive \
    LF_VERSION="${LF_VERSION}" \
    LF_COMMIT="${LF_COMMIT}" \
    LF_CHANNEL="${LF_CHANNEL}" \
    LF_BUILT_AT="${LF_BUILT_AT}" \
    HTTP_PROXY="${HTTP_PROXY}" \
    HTTPS_PROXY="${HTTPS_PROXY}"

RUN apt-get update && apt-get install -y --no-install-recommends \
    sudo openssh-server nginx apache2 haproxy ufw iptables nftables cron rsyslog auditd \
    acl lvm2 iproute2 dnsutils bind9 bind9-utils net-tools curl wget jq vim nano git unzip gnupg \
    python3 python3-yaml ansible gawk sed grep findutils coreutils libxml2-utils \
    openjdk-17-jre-headless postgresql postgresql-client redis-server redis-tools \
    prometheus docker.io tmux tree \
    tar gzip bzip2 xz-utils openssl ca-certificates \
    procps psmisc lsof htop fail2ban rsync strace sysstat \
    && rm -rf /var/lib/apt/lists/*

# Install official Terraform, kubectl, and Helm CLIs (amd64/arm64 auto-detected, honors LF_CURL_INSECURE=1 fallback)
RUN ARCH="$(dpkg --print-architecture)" \
    && CURL_FLAGS="-fsSL" \
    && if [ "${LF_CURL_INSECURE}" = "1" ]; then \
         echo "WARN: LF_CURL_INSECURE=1 enabled (TLS verification disabled for curl)" >&2; \
         CURL_FLAGS="-fsSLk"; \
       fi \
    && curl ${CURL_FLAGS} "https://releases.hashicorp.com/terraform/1.10.3/terraform_1.10.3_linux_${ARCH}.zip" -o /tmp/tf.zip \
    && unzip -q /tmp/tf.zip -d /usr/local/bin \
    && rm -f /tmp/tf.zip \
    && curl ${CURL_FLAGS} "https://dl.k8s.io/release/v1.32.0/bin/linux/${ARCH}/kubectl" -o /usr/local/bin/kubectl \
    && chmod +x /usr/local/bin/kubectl \
    && curl ${CURL_FLAGS} "https://get.helm.sh/helm-v3.17.0-linux-${ARCH}.tar.gz" -o /tmp/helm.tar.gz \
    && tar -xzf /tmp/helm.tar.gz -C /tmp \
    && mv "/tmp/linux-${ARCH}/helm" /usr/local/bin/helm \
    && rm -rf /tmp/helm.tar.gz "/tmp/linux-${ARCH}"

RUN useradd -m -s /bin/bash -G sudo student \
    && echo "student ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/student \
    && chmod 0440 /etc/sudoers.d/student

WORKDIR /root
ENTRYPOINT ["/bin/bash", "-l"]
