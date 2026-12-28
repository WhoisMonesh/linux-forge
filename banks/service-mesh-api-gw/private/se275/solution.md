```bash
grep -n 'LEGACY_DRIFT_SE275' /etc/apisix/upstreams/data.yaml
sed -i 's|LEGACY_DRIFT_SE275|id: data-up|g' /etc/apisix/upstreams/data.yaml
cat /etc/apisix/upstreams/data.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/data.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE275`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
