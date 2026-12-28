```bash
grep -n 'LEGACY_DRIFT_SE267' /etc/apisix/upstreams/cert.yaml
sed -i 's|LEGACY_DRIFT_SE267|id: cert-up|g' /etc/apisix/upstreams/cert.yaml
cat /etc/apisix/upstreams/cert.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/cert.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE267`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
