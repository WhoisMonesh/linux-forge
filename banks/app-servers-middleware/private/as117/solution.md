```bash
grep -n '19999' /etc/caddy/sites/grpc.caddy
sed -i 's|19999|8617|g' /etc/caddy/sites/grpc.caddy
cat /etc/caddy/sites/grpc.caddy
```

**Root cause & fix:** The pre-staged file `/etc/caddy/sites/grpc.caddy` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
