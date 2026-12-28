```bash
grep -n 'LEGACY_DRIFT_ED153' /etc/squid/conf.d/dns.conf
sed -i 's|LEGACY_DRIFT_ED153|allow_dns|g' /etc/squid/conf.d/dns.conf
cat /etc/squid/conf.d/dns.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/dns.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED153`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
