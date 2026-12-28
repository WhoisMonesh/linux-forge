```bash
grep -n 'LEGACY_DRIFT_RH196' /etc/tmpfiles.d/batch.conf
sed -i 's|LEGACY_DRIFT_RH196|/run/batch|g' /etc/tmpfiles.d/batch.conf
cat /etc/tmpfiles.d/batch.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/batch.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH196`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
