```bash
grep -n 'LEGACY_DRIFT_SE176' /etc/envoy/clusters/img.yaml
sed -i 's|LEGACY_DRIFT_SE176|name: img_cluster|g' /etc/envoy/clusters/img.yaml
cat /etc/envoy/clusters/img.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/img.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE176`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
