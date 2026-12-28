```bash
grep -n 'LEGACY_DRIFT_ED064' /etc/dovecot/conf.d/90-adm.conf
sed -i 's|LEGACY_DRIFT_ED064|namespace adm|g' /etc/dovecot/conf.d/90-adm.conf
cat /etc/dovecot/conf.d/90-adm.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-adm.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED064`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
