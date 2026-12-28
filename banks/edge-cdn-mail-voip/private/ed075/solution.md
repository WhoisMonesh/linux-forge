```bash
grep -n 'LEGACY_DRIFT_ED075' /etc/dovecot/conf.d/90-boot.conf
sed -i 's|LEGACY_DRIFT_ED075|namespace boot|g' /etc/dovecot/conf.d/90-boot.conf
cat /etc/dovecot/conf.d/90-boot.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-boot.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED075`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
