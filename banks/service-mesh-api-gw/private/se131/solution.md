```bash
grep -n 'LEGACY_DRIFT_SE131' /etc/envoy/clusters/auth.yaml
sed -i 's|LEGACY_DRIFT_SE131|name: auth_cluster|g' /etc/envoy/clusters/auth.yaml
cat /etc/envoy/clusters/auth.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/auth.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE131`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
