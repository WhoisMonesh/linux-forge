```bash
grep -n 'LEGACY_DRIFT_RH246' /etc/tmpfiles.d/map.conf
sed -i 's|LEGACY_DRIFT_RH246|/run/map|g' /etc/tmpfiles.d/map.conf
cat /etc/tmpfiles.d/map.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/map.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH246`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
