```bash
grep -n 'LEGACY_DRIFT_RH226' /etc/tmpfiles.d/form.conf
sed -i 's|LEGACY_DRIFT_RH226|/run/form|g' /etc/tmpfiles.d/form.conf
cat /etc/tmpfiles.d/form.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/form.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH226`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
