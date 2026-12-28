```bash
grep -n 'LEGACY_DRIFT_SE186' /etc/envoy/clusters/meta.yaml
sed -i 's|LEGACY_DRIFT_SE186|name: meta_cluster|g' /etc/envoy/clusters/meta.yaml
cat /etc/envoy/clusters/meta.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/meta.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE186`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
