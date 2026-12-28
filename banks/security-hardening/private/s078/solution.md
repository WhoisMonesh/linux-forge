```bash
mkdir -p /etc/audit/rules.d
cat <<'EOF' > /etc/audit/rules.d/group.rules
-w /etc/group -p wa -k group
EOF
```
