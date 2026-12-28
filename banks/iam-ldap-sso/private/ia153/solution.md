```bash
grep -n 'legacy_group_ia153' /etc/sssd/conf.d/dns.conf
sed -i 's|legacy_group_ia153|[domain/dns.internal]|g' /etc/sssd/conf.d/dns.conf
chmod 0600 /etc/sssd/conf.d/dns.conf
cat /etc/sssd/conf.d/dns.conf
```

**Root cause & fix:** The pre-staged file `/etc/sssd/conf.d/dns.conf` contained a drifted/misconfigured value (`legacy_group_ia153`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
