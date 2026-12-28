```bash
mkdir -p /etc/ssh/sshd_config.d
cat <<'EOF' > /etc/ssh/sshd_config.d/04-agentfwd.conf
AllowAgentForwarding no
EOF
```
