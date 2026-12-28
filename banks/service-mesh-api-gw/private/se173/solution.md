```bash
grep -n 'LEGACY_DRIFT_SE173' /etc/envoy/clusters/hr.yaml
sed -i 's|LEGACY_DRIFT_SE173|name: hr_cluster|g' /etc/envoy/clusters/hr.yaml
cat /etc/envoy/clusters/hr.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/hr.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE173`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
