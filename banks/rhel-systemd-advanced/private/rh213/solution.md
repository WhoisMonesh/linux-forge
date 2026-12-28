```bash
grep -n 'LEGACY_DRIFT_RH213' /etc/tmpfiles.d/data.conf
sed -i 's|LEGACY_DRIFT_RH213|/run/data|g' /etc/tmpfiles.d/data.conf
cat /etc/tmpfiles.d/data.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/data.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH213`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
