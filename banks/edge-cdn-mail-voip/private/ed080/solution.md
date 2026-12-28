```bash
grep -n 'LEGACY_DRIFT_ED080' /etc/dovecot/conf.d/90-cdn.conf
sed -i 's|LEGACY_DRIFT_ED080|namespace cdn|g' /etc/dovecot/conf.d/90-cdn.conf
cat /etc/dovecot/conf.d/90-cdn.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-cdn.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED080`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
