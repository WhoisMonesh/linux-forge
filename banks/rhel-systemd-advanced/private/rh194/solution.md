```bash
grep -n 'LEGACY_DRIFT_RH194' /etc/tmpfiles.d/auto.conf
sed -i 's|LEGACY_DRIFT_RH194|/run/auto|g' /etc/tmpfiles.d/auto.conf
cat /etc/tmpfiles.d/auto.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/auto.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH194`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
