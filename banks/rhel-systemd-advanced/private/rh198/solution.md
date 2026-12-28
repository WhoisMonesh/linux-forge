```bash
grep -n 'LEGACY_DRIFT_RH198' /etc/tmpfiles.d/blob.conf
sed -i 's|LEGACY_DRIFT_RH198|/run/blob|g' /etc/tmpfiles.d/blob.conf
cat /etc/tmpfiles.d/blob.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/blob.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH198`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
