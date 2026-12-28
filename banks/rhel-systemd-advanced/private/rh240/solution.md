```bash
grep -n 'LEGACY_DRIFT_RH240' /etc/tmpfiles.d/inv.conf
sed -i 's|LEGACY_DRIFT_RH240|/run/inv|g' /etc/tmpfiles.d/inv.conf
cat /etc/tmpfiles.d/inv.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/inv.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH240`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
