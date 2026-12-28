```bash
grep -n 'LEGACY_DRIFT_RH219' /etc/tmpfiles.d/evt.conf
sed -i 's|LEGACY_DRIFT_RH219|/run/evt|g' /etc/tmpfiles.d/evt.conf
cat /etc/tmpfiles.d/evt.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/evt.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH219`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
