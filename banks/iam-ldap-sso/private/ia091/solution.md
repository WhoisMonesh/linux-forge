```bash
grep -n 'LEGACY_DRIFT_IA091' /etc/krb5.conf.d/dns.conf
sed -i 's|LEGACY_DRIFT_IA091|DNS.INTERNAL|g' /etc/krb5.conf.d/dns.conf
cat /etc/krb5.conf.d/dns.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/dns.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA091`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
