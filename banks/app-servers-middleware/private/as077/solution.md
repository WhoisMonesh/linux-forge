```bash
grep -n '19999' /etc/traefik/dynamic/grpc.yml
sed -i 's|19999|8577|g' /etc/traefik/dynamic/grpc.yml
cat /etc/traefik/dynamic/grpc.yml
```

**Root cause & fix:** The pre-staged file `/etc/traefik/dynamic/grpc.yml` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
