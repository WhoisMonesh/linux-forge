```bash
grep -n 'LEGACY_DRIFT_ED231' /etc/cloudflared/conf.d/grpc.yml
sed -i 's|LEGACY_DRIFT_ED231|grpc.edge.example.com|g' /etc/cloudflared/conf.d/grpc.yml
cat /etc/cloudflared/conf.d/grpc.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/grpc.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED231`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
