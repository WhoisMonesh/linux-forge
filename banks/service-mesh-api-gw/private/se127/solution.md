```bash
grep -n 'LEGACY_DRIFT_SE127' /etc/envoy/clusters/alert.yaml
sed -i 's|LEGACY_DRIFT_SE127|name: alert_cluster|g' /etc/envoy/clusters/alert.yaml
cat /etc/envoy/clusters/alert.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/alert.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE127`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
