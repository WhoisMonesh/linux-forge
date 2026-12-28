```bash
grep -n 'LEGACY_DRIFT_SE183' /etc/envoy/clusters/mail.yaml
sed -i 's|LEGACY_DRIFT_SE183|name: mail_cluster|g' /etc/envoy/clusters/mail.yaml
cat /etc/envoy/clusters/mail.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/mail.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE183`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
