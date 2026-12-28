```bash
grep -n 'LEGACY_DRIFT_SE256' /etc/apisix/upstreams/auto.yaml
sed -i 's|LEGACY_DRIFT_SE256|id: auto-up|g' /etc/apisix/upstreams/auto.yaml
cat /etc/apisix/upstreams/auto.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/auto.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE256`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
