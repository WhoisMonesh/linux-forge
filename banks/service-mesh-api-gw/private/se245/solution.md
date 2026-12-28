```bash
grep -n 'LEGACY_DRIFT_SE245' /etc/kong/routes/mail.yaml
sed -i 's|LEGACY_DRIFT_SE245|name: mail-svc|g' /etc/kong/routes/mail.yaml
cat /etc/kong/routes/mail.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/mail.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE245`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
