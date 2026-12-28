```bash
grep -n 'LEGACY_DRIFT_ED114' /etc/dovecot/conf.d/90-img.conf
sed -i 's|LEGACY_DRIFT_ED114|namespace img|g' /etc/dovecot/conf.d/90-img.conf
cat /etc/dovecot/conf.d/90-img.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-img.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED114`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
