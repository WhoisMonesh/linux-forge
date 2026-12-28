```bash
mkdir -p /etc/audit/rules.d
cat <<'EOF' > /etc/audit/rules.d/sudoers-d.rules
-w /etc/sudoers.d/ -p wa -k scope
EOF
```
