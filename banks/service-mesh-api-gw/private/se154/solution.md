```bash
grep -n 'LEGACY_DRIFT_SE154' /etc/envoy/clusters/docs.yaml
sed -i 's|LEGACY_DRIFT_SE154|name: docs_cluster|g' /etc/envoy/clusters/docs.yaml
cat /etc/envoy/clusters/docs.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/docs.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE154`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
