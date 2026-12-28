```bash
grep -n 'LEGACY_DRIFT_RH238' /etc/tmpfiles.d/img.conf
sed -i 's|LEGACY_DRIFT_RH238|/run/img|g' /etc/tmpfiles.d/img.conf
cat /etc/tmpfiles.d/img.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/img.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH238`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
