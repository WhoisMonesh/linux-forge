```bash
grep -n 'LEGACY_DRIFT_ED085' /etc/dovecot/conf.d/90-cms.conf
sed -i 's|LEGACY_DRIFT_ED085|namespace cms|g' /etc/dovecot/conf.d/90-cms.conf
cat /etc/dovecot/conf.d/90-cms.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-cms.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED085`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
