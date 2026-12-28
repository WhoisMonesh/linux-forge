```bash
grep -n 'LEGACY_DRIFT_RH189' /etc/tmpfiles.d/alert.conf
sed -i 's|LEGACY_DRIFT_RH189|/run/alert|g' /etc/tmpfiles.d/alert.conf
cat /etc/tmpfiles.d/alert.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/alert.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH189`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
