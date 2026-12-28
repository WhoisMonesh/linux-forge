```bash
grep -n 'LEGACY_DRIFT_SE284' /etc/apisix/upstreams/file.yaml
sed -i 's|LEGACY_DRIFT_SE284|id: file-up|g' /etc/apisix/upstreams/file.yaml
cat /etc/apisix/upstreams/file.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/file.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE284`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
