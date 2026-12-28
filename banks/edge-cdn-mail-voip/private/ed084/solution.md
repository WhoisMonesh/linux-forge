```bash
grep -n 'LEGACY_DRIFT_ED084' /etc/dovecot/conf.d/90-cli.conf
sed -i 's|LEGACY_DRIFT_ED084|namespace cli|g' /etc/dovecot/conf.d/90-cli.conf
cat /etc/dovecot/conf.d/90-cli.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-cli.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED084`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
