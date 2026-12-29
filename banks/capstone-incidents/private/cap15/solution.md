```bash
sed -i 's|"mtu": 9000|"mtu": 1450|g' /etc/docker/daemon.json
sed -i 's|"log-driver": "syslog"|"log-driver": "json-file"|g' /etc/docker/daemon.json
systemctl start docker
```

**Root cause & fix:** Jumbo MTU `9000` blackholed packets over overlay networking and `docker.service` was stopped.
