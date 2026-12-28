```bash
grep -n 'LEGACY_DRIFT_SE215' /etc/apparmor.d/local/dns
sed -i 's|LEGACY_DRIFT_SE215|/usr/local/bin/dns|g' /etc/apparmor.d/local/dns
cat /etc/apparmor.d/local/dns
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/dns` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE215`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
