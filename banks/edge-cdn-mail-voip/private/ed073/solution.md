```bash
grep -n 'LEGACY_DRIFT_ED073' /etc/dovecot/conf.d/90-bill.conf
sed -i 's|LEGACY_DRIFT_ED073|namespace bill|g' /etc/dovecot/conf.d/90-bill.conf
cat /etc/dovecot/conf.d/90-bill.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-bill.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED073`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
