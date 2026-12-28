```bash
grep -n 'LEGACY_DRIFT_SE307' /etc/apisix/upstreams/mail.yaml
sed -i 's|LEGACY_DRIFT_SE307|id: mail-up|g' /etc/apisix/upstreams/mail.yaml
cat /etc/apisix/upstreams/mail.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/mail.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE307`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
