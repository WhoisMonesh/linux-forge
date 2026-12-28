```bash
mkdir -p /etc/audit/rules.d
cat <<'EOF' > /etc/audit/rules.d/identity.rules
-w /etc/passwd -p wa -k identity
EOF
```
