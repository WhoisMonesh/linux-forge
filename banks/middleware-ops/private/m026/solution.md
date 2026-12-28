```bash
grep -n 'STALE_ADDR_M026' /etc/nginx/sites-available/grpc-edge.conf
sed -i 's|STALE_ADDR_M026|127.0.0.1:8125|g' /etc/nginx/sites-available/grpc-edge.conf
ln -sfn /etc/nginx/sites-available/grpc-edge.conf /etc/nginx/sites-enabled/grpc-edge.conf
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/nginx/sites-available/grpc-edge.conf` contained a drifted/misconfigured value (`STALE_ADDR_M026`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
