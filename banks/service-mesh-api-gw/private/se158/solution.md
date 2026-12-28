```bash
grep -n 'LEGACY_DRIFT_SE158' /etc/envoy/clusters/exp.yaml
sed -i 's|LEGACY_DRIFT_SE158|name: exp_cluster|g' /etc/envoy/clusters/exp.yaml
cat /etc/envoy/clusters/exp.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/exp.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE158`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
