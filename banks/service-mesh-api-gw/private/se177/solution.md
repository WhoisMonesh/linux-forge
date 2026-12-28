```bash
grep -n 'LEGACY_DRIFT_SE177' /etc/envoy/clusters/ing.yaml
sed -i 's|LEGACY_DRIFT_SE177|name: ing_cluster|g' /etc/envoy/clusters/ing.yaml
cat /etc/envoy/clusters/ing.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/ing.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE177`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
