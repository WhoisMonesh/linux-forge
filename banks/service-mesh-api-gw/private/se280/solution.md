```bash
grep -n 'LEGACY_DRIFT_SE280' /etc/apisix/upstreams/etl.yaml
sed -i 's|LEGACY_DRIFT_SE280|id: etl-up|g' /etc/apisix/upstreams/etl.yaml
cat /etc/apisix/upstreams/etl.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/etl.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE280`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
