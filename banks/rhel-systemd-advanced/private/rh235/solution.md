```bash
grep -n 'LEGACY_DRIFT_RH235' /etc/tmpfiles.d/hr.conf
sed -i 's|LEGACY_DRIFT_RH235|/run/hr|g' /etc/tmpfiles.d/hr.conf
cat /etc/tmpfiles.d/hr.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/hr.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH235`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
