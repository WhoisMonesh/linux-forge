```bash
grep -n 'LEGACY_DRIFT_RH210' /etc/tmpfiles.d/core.conf
sed -i 's|LEGACY_DRIFT_RH210|/run/core|g' /etc/tmpfiles.d/core.conf
cat /etc/tmpfiles.d/core.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/core.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH210`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
