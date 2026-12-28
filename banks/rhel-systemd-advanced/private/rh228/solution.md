```bash
grep -n 'LEGACY_DRIFT_RH228' /etc/tmpfiles.d/geo.conf
sed -i 's|LEGACY_DRIFT_RH228|/run/geo|g' /etc/tmpfiles.d/geo.conf
cat /etc/tmpfiles.d/geo.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/geo.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH228`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
