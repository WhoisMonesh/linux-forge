```bash
grep -n 'LEGACY_DRIFT_SE160' /etc/envoy/clusters/file.yaml
sed -i 's|LEGACY_DRIFT_SE160|name: file_cluster|g' /etc/envoy/clusters/file.yaml
cat /etc/envoy/clusters/file.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/file.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE160`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
