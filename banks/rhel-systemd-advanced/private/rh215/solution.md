```bash
grep -n 'LEGACY_DRIFT_RH215' /etc/tmpfiles.d/dns.conf
sed -i 's|LEGACY_DRIFT_RH215|/run/dns|g' /etc/tmpfiles.d/dns.conf
cat /etc/tmpfiles.d/dns.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/dns.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH215`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
