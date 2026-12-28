```bash
grep -n 'LEGACY_DRIFT_SE150' /etc/envoy/clusters/cron.yaml
sed -i 's|LEGACY_DRIFT_SE150|name: cron_cluster|g' /etc/envoy/clusters/cron.yaml
cat /etc/envoy/clusters/cron.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/cron.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE150`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
