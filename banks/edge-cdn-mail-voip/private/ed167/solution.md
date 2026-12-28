```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/git.conf
acl allow_git dstdomain .git.internal
http_access allow allow_git
EOF
```
