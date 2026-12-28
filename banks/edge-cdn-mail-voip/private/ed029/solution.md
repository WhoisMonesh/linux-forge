```bash
grep -n 'LEGACY_DRIFT_ED029' /etc/postfix/maps/dns.cf
sed -i 's|LEGACY_DRIFT_ED029|dns.corp.internal|g' /etc/postfix/maps/dns.cf
cat /etc/postfix/maps/dns.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/dns.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED029`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
