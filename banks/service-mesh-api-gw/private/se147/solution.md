```bash
grep -n 'LEGACY_DRIFT_SE147' /etc/envoy/clusters/cms.yaml
sed -i 's|LEGACY_DRIFT_SE147|name: cms_cluster|g' /etc/envoy/clusters/cms.yaml
cat /etc/envoy/clusters/cms.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/cms.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE147`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
