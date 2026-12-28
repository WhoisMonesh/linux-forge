```bash
grep -n 'LEGACY_DRIFT_SE126' /etc/envoy/clusters/adm.yaml
sed -i 's|LEGACY_DRIFT_SE126|name: adm_cluster|g' /etc/envoy/clusters/adm.yaml
cat /etc/envoy/clusters/adm.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/adm.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE126`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
