```bash
grep -n 'LEGACY_DRIFT_SE129' /etc/envoy/clusters/app.yaml
sed -i 's|LEGACY_DRIFT_SE129|name: app_cluster|g' /etc/envoy/clusters/app.yaml
cat /etc/envoy/clusters/app.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/app.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE129`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
