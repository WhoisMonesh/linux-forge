```bash
grep -n 'LEGACY_DRIFT_RH214' /etc/tmpfiles.d/db.conf
sed -i 's|LEGACY_DRIFT_RH214|/run/db|g' /etc/tmpfiles.d/db.conf
cat /etc/tmpfiles.d/db.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/db.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH214`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
