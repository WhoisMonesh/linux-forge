```bash
grep -n 'restart_policy_never' /etc/tmpfiles.d/dns.conf
sed -i 's|restart_policy_never|/run/dns|g' /etc/tmpfiles.d/dns.conf
cat /etc/tmpfiles.d/dns.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/dns.conf` contained a drifted/misconfigured value (`restart_policy_never`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
