```bash
grep -n 'LEGACY_DRIFT_SE145' /etc/envoy/clusters/ci.yaml
sed -i 's|LEGACY_DRIFT_SE145|name: ci_cluster|g' /etc/envoy/clusters/ci.yaml
cat /etc/envoy/clusters/ci.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/ci.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE145`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
