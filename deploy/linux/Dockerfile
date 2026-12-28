FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y --no-install-recommends \
    sudo openssh-server nginx ufw iptables cron acl lvm2 \
    iproute2 dnsutils net-tools curl wget jq vim nano git \
    tar gzip bzip2 openssl procps psmisc lsof htop fail2ban rsync \
    && rm -rf /var/lib/apt/lists/*

RUN useradd -m -s /bin/bash -G sudo student \
    && echo "student ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/student \
    && chmod 0440 /etc/sudoers.d/student

WORKDIR /root
CMD ["/bin/bash", "-l"]
