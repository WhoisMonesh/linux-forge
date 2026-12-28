```bash
grep -n 'LEGACY_DRIFT_ED091' /etc/dovecot/conf.d/90-dns.conf
sed -i 's|LEGACY_DRIFT_ED091|namespace dns|g' /etc/dovecot/conf.d/90-dns.conf
cat /etc/dovecot/conf.d/90-dns.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-dns.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED091`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
