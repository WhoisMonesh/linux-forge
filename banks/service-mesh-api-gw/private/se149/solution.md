```bash
grep -n 'LEGACY_DRIFT_SE149' /etc/envoy/clusters/crm.yaml
sed -i 's|LEGACY_DRIFT_SE149|name: crm_cluster|g' /etc/envoy/clusters/crm.yaml
cat /etc/envoy/clusters/crm.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/crm.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE149`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
