```bash
grep -n 'mtls_mode_disabled' /etc/envoy/clusters/cms.yaml
sed -i 's|mtls_mode_disabled|name: cms_cluster|g' /etc/envoy/clusters/cms.yaml
cat /etc/envoy/clusters/cms.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/cms.yaml` contained a drifted/misconfigured value (`mtls_mode_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
