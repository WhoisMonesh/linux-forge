```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/git-tag.sh
#!/usr/bin/env bash
git status
EOF
chmod +x /usr/local/bin/git-tag.sh
```
