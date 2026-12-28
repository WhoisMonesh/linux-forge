```bash
mkdir -p /etc/audit/rules.d
cat <<'EOF' > /etc/audit/rules.d/systemd.rules
-w /etc/systemd/system/ -p wa -k units
EOF
```
