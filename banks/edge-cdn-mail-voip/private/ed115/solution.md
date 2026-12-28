```bash
grep -n 'LEGACY_DRIFT_ED115' /etc/dovecot/conf.d/90-ing.conf
sed -i 's|LEGACY_DRIFT_ED115|namespace ing|g' /etc/dovecot/conf.d/90-ing.conf
cat /etc/dovecot/conf.d/90-ing.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-ing.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED115`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
