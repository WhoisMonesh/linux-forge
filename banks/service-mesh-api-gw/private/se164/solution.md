```bash
grep -n 'LEGACY_DRIFT_SE164' /etc/envoy/clusters/form.yaml
sed -i 's|LEGACY_DRIFT_SE164|name: form_cluster|g' /etc/envoy/clusters/form.yaml
cat /etc/envoy/clusters/form.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/form.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE164`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
