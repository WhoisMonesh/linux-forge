```bash
grep -n 'LEGACY_DRIFT_SE260' /etc/apisix/upstreams/blob.yaml
sed -i 's|LEGACY_DRIFT_SE260|id: blob-up|g' /etc/apisix/upstreams/blob.yaml
cat /etc/apisix/upstreams/blob.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/blob.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE260`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
