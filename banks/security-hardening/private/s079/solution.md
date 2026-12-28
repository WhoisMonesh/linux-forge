```bash
mkdir -p /etc/audit/rules.d
cat <<'EOF' > /etc/audit/rules.d/sudoers.rules
-w /etc/sudoers -p wa -k scope
EOF
```
