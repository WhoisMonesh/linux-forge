```bash
grep -n 'LEGACY_DRIFT_ST091' /etc/mdadm/conf.d/dns.conf
sed -i 's|LEGACY_DRIFT_ST091|/dev/md/dns|g' /etc/mdadm/conf.d/dns.conf
cat /etc/mdadm/conf.d/dns.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/dns.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST091`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
