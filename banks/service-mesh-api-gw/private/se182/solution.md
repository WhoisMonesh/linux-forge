```bash
grep -n 'LEGACY_DRIFT_SE182' /etc/envoy/clusters/log.yaml
sed -i 's|LEGACY_DRIFT_SE182|name: log_cluster|g' /etc/envoy/clusters/log.yaml
cat /etc/envoy/clusters/log.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/log.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE182`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
