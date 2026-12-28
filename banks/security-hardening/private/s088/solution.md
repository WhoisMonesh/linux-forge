```bash
mkdir -p /etc/audit/rules.d
cat <<'EOF' > /etc/audit/rules.d/nginx.rules
-w /etc/nginx/ -p wa -k web
EOF
```
