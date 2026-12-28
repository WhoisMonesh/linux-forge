```bash
grep -n 'LEGACY_DRIFT_SE205' /etc/apparmor.d/local/cert
sed -i 's|LEGACY_DRIFT_SE205|/usr/local/bin/cert|g' /etc/apparmor.d/local/cert
cat /etc/apparmor.d/local/cert
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/cert` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE205`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
