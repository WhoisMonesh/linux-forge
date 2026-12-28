```bash
grep -n 'LEGACY_DRIFT_SE162' /etc/envoy/clusters/flag.yaml
sed -i 's|LEGACY_DRIFT_SE162|name: flag_cluster|g' /etc/envoy/clusters/flag.yaml
cat /etc/envoy/clusters/flag.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/flag.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE162`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
