```bash
grep -n 'LEGACY_DRIFT_RH244' /etc/tmpfiles.d/log.conf
sed -i 's|LEGACY_DRIFT_RH244|/run/log|g' /etc/tmpfiles.d/log.conf
cat /etc/tmpfiles.d/log.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/log.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH244`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
