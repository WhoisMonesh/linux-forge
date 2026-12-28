```bash
grep -n 'LEGACY_DRIFT_RH191' /etc/tmpfiles.d/app.conf
sed -i 's|LEGACY_DRIFT_RH191|/run/app|g' /etc/tmpfiles.d/app.conf
cat /etc/tmpfiles.d/app.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/app.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH191`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
