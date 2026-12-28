```bash
grep -n 'LEGACY_DRIFT_ED183' /etc/squid/conf.d/mail.conf
sed -i 's|LEGACY_DRIFT_ED183|allow_mail|g' /etc/squid/conf.d/mail.conf
cat /etc/squid/conf.d/mail.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/mail.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED183`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
