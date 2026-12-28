```bash
grep -n 'LEGACY_DRIFT_SE180' /etc/envoy/clusters/key.yaml
sed -i 's|LEGACY_DRIFT_SE180|name: key_cluster|g' /etc/envoy/clusters/key.yaml
cat /etc/envoy/clusters/key.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/key.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE180`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
