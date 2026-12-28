```bash
grep -n 'LEGACY_DRIFT_SE251' /etc/apisix/upstreams/alert.yaml
sed -i 's|LEGACY_DRIFT_SE251|id: alert-up|g' /etc/apisix/upstreams/alert.yaml
cat /etc/apisix/upstreams/alert.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/alert.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE251`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
