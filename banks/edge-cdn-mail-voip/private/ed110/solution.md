```bash
grep -n 'LEGACY_DRIFT_ED110' /etc/dovecot/conf.d/90-hook.conf
sed -i 's|LEGACY_DRIFT_ED110|namespace hook|g' /etc/dovecot/conf.d/90-hook.conf
cat /etc/dovecot/conf.d/90-hook.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-hook.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED110`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
