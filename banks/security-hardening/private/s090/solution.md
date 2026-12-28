```bash
mkdir -p /etc/audit/rules.d
cat <<'EOF' > /etc/audit/rules.d/modules.rules
-w /sbin/insmod -p x -k modules
EOF
```
