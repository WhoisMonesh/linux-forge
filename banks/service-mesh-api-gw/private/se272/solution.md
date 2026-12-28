```bash
grep -n 'LEGACY_DRIFT_SE272' /etc/apisix/upstreams/core.yaml
sed -i 's|LEGACY_DRIFT_SE272|id: core-up|g' /etc/apisix/upstreams/core.yaml
cat /etc/apisix/upstreams/core.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/core.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE272`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
