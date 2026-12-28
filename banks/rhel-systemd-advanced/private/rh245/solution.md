```bash
grep -n 'LEGACY_DRIFT_RH245' /etc/tmpfiles.d/mail.conf
sed -i 's|LEGACY_DRIFT_RH245|/run/mail|g' /etc/tmpfiles.d/mail.conf
cat /etc/tmpfiles.d/mail.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/mail.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH245`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
