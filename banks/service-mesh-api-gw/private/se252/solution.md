```bash
grep -n 'LEGACY_DRIFT_SE252' /etc/apisix/upstreams/api.yaml
sed -i 's|LEGACY_DRIFT_SE252|id: api-up|g' /etc/apisix/upstreams/api.yaml
cat /etc/apisix/upstreams/api.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/api.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE252`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
