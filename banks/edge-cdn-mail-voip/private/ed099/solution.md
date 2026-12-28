```bash
grep -n 'LEGACY_DRIFT_ED099' /etc/dovecot/conf.d/90-fin.conf
sed -i 's|LEGACY_DRIFT_ED099|namespace fin|g' /etc/dovecot/conf.d/90-fin.conf
cat /etc/dovecot/conf.d/90-fin.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-fin.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED099`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
