```bash
grep -n 'LEGACY_DRIFT_SE134' /etc/envoy/clusters/batch.yaml
sed -i 's|LEGACY_DRIFT_SE134|name: batch_cluster|g' /etc/envoy/clusters/batch.yaml
cat /etc/envoy/clusters/batch.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/batch.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE134`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
