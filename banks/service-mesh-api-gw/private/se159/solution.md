```bash
grep -n 'LEGACY_DRIFT_SE159' /etc/envoy/clusters/fed.yaml
sed -i 's|LEGACY_DRIFT_SE159|name: fed_cluster|g' /etc/envoy/clusters/fed.yaml
cat /etc/envoy/clusters/fed.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/fed.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE159`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
