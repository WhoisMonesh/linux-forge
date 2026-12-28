```bash
grep -n 'LEGACY_DRIFT_ED095' /etc/dovecot/conf.d/90-evt.conf
sed -i 's|LEGACY_DRIFT_ED095|namespace evt|g' /etc/dovecot/conf.d/90-evt.conf
cat /etc/dovecot/conf.d/90-evt.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-evt.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED095`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
