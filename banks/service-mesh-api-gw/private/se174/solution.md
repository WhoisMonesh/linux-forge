```bash
grep -n 'mtls_mode_disabled' /etc/envoy/clusters/iam.yaml
sed -i 's|mtls_mode_disabled|name: iam_cluster|g' /etc/envoy/clusters/iam.yaml
cat /etc/envoy/clusters/iam.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/iam.yaml` contained a drifted/misconfigured value (`mtls_mode_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
