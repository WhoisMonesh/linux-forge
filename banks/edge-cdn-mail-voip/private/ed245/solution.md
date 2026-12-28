```bash
grep -n 'LEGACY_DRIFT_ED245' /etc/cloudflared/conf.d/mail.yml
sed -i 's|LEGACY_DRIFT_ED245|mail.edge.example.com|g' /etc/cloudflared/conf.d/mail.yml
cat /etc/cloudflared/conf.d/mail.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/mail.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED245`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
