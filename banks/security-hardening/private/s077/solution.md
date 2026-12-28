```bash
mkdir -p /etc/audit/rules.d
cat <<'EOF' > /etc/audit/rules.d/shadow.rules
-w /etc/shadow -p wa -k shadow
EOF
```
