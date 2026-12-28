```bash
mkdir -p /etc/audit/rules.d
cat <<'EOF' > /etc/audit/rules.d/hosts.rules
-w /etc/hosts -p wa -k network
EOF
```
