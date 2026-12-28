```bash
grep -n 'LEGACY_DRIFT_ST215' /etc/samba/conf.d/dns.conf
sed -i 's|LEGACY_DRIFT_ST215|path = /srv/smb/dns|g' /etc/samba/conf.d/dns.conf
cat /etc/samba/conf.d/dns.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/dns.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST215`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
