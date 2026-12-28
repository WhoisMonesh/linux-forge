```bash
mkdir -p /etc/audit/rules.d
cat <<'EOF' > /etc/audit/rules.d/sysctl.rules
-w /etc/sysctl.conf -p wa -k sysctl
EOF
```
