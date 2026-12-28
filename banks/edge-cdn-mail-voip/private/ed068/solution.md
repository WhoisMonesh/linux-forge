```bash
grep -n 'LEGACY_DRIFT_ED068' /etc/dovecot/conf.d/90-arch.conf
sed -i 's|LEGACY_DRIFT_ED068|namespace arch|g' /etc/dovecot/conf.d/90-arch.conf
cat /etc/dovecot/conf.d/90-arch.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-arch.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED068`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
