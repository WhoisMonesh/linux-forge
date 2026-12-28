```bash
grep -n 'LEGACY_DRIFT_SE140' /etc/envoy/clusters/calc.yaml
sed -i 's|LEGACY_DRIFT_SE140|name: calc_cluster|g' /etc/envoy/clusters/calc.yaml
cat /etc/envoy/clusters/calc.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/calc.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE140`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
