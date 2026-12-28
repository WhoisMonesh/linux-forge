```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/git.cf
git.corp.internal smtp:[10.40.1.52]:25
EOF
```
