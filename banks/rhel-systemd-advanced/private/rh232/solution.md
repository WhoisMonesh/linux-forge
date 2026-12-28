```bash
grep -n 'LEGACY_DRIFT_RH232' /etc/tmpfiles.d/gw.conf
sed -i 's|LEGACY_DRIFT_RH232|/run/gw|g' /etc/tmpfiles.d/gw.conf
cat /etc/tmpfiles.d/gw.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/gw.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH232`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
