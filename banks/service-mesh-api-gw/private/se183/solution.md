```bash
grep -n 'mtls_mode_disabled' /etc/envoy/clusters/mail.yaml
sed -i 's|mtls_mode_disabled|name: mail_cluster|g' /etc/envoy/clusters/mail.yaml
cat /etc/envoy/clusters/mail.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/mail.yaml` contained a drifted/misconfigured value (`mtls_mode_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
