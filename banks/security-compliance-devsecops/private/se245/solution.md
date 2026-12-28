```bash
grep -n 'LEGACY_DRIFT_SE245' /etc/apparmor.d/local/mail
sed -i 's|LEGACY_DRIFT_SE245|/usr/local/bin/mail|g' /etc/apparmor.d/local/mail
cat /etc/apparmor.d/local/mail
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/mail` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE245`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
