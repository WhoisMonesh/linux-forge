```bash
grep -n 'LEGACY_DRIFT_ED103' /etc/dovecot/conf.d/90-fw.conf
sed -i 's|LEGACY_DRIFT_ED103|namespace fw|g' /etc/dovecot/conf.d/90-fw.conf
cat /etc/dovecot/conf.d/90-fw.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-fw.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED103`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
