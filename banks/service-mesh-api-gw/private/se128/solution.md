```bash
grep -n 'LEGACY_DRIFT_SE128' /etc/envoy/clusters/api.yaml
sed -i 's|LEGACY_DRIFT_SE128|name: api_cluster|g' /etc/envoy/clusters/api.yaml
cat /etc/envoy/clusters/api.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/api.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE128`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
