```bash
grep -n 'LEGACY_DRIFT_RH242' /etc/tmpfiles.d/key.conf
sed -i 's|LEGACY_DRIFT_RH242|/run/key|g' /etc/tmpfiles.d/key.conf
cat /etc/tmpfiles.d/key.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/key.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH242`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
