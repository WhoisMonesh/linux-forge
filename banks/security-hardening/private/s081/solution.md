```bash
mkdir -p /etc/audit/rules.d
cat <<'EOF' > /etc/audit/rules.d/sshd.rules
-w /etc/ssh/sshd_config -p wa -k sshd
EOF
```
