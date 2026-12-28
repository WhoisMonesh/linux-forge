```bash
mkdir -p /etc/ssh/sshd_config.d
cat <<'EOF' > /etc/ssh/sshd_config.d/03-tcpfwd.conf
AllowTcpForwarding no
EOF
```
