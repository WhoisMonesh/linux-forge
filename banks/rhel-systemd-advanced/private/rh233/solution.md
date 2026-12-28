```bash
grep -n 'LEGACY_DRIFT_RH233' /etc/tmpfiles.d/ha.conf
sed -i 's|LEGACY_DRIFT_RH233|/run/ha|g' /etc/tmpfiles.d/ha.conf
cat /etc/tmpfiles.d/ha.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/ha.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH233`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
