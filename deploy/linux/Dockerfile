FROM ubuntu:24.04

LABEL com.linux-forge.managed="true" \
      org.opencontainers.image.title="linux-forge lab node" \
      org.opencontainers.image.source="https://github.com/WhoisMonesh/linux-forge"

ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y --no-install-recommends \
    sudo openssh-server nginx apache2 haproxy ufw iptables nftables cron rsyslog auditd \
    acl lvm2 iproute2 dnsutils bind9-utils net-tools curl wget jq vim nano git unzip gnupg \
    python3 python3-yaml ansible gawk sed grep findutils coreutils libxml2-utils \
    openjdk-17-jre-headless postgresql-client redis-tools tmux tree \
    tar gzip bzip2 xz-utils openssl ca-certificates \
    procps psmisc lsof htop fail2ban rsync strace sysstat \
    && rm -rf /var/lib/apt/lists/*

# Install official Terraform CLI (amd64/arm64 auto-detected)
RUN ARCH="$(dpkg --print-architecture)" \
    && curl -fsSL "https://releases.hashicorp.com/terraform/1.10.3/terraform_1.10.3_linux_${ARCH}.zip" -o /tmp/tf.zip \
    && unzip -q /tmp/tf.zip -d /usr/local/bin \
    && rm -f /tmp/tf.zip

RUN useradd -m -s /bin/bash -G sudo student \
    && echo "student ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/student \
    && chmod 0440 /etc/sudoers.d/student

WORKDIR /root
CMD ["/bin/bash", "-l"]
