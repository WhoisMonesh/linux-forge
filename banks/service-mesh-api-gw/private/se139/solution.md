```bash
grep -n 'LEGACY_DRIFT_SE139' /etc/envoy/clusters/cache.yaml
sed -i 's|LEGACY_DRIFT_SE139|name: cache_cluster|g' /etc/envoy/clusters/cache.yaml
cat /etc/envoy/clusters/cache.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/cache.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE139`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
