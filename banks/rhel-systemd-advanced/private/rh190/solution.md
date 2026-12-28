```bash
grep -n 'LEGACY_DRIFT_RH190' /etc/tmpfiles.d/api.conf
sed -i 's|LEGACY_DRIFT_RH190|/run/api|g' /etc/tmpfiles.d/api.conf
cat /etc/tmpfiles.d/api.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/api.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH190`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
