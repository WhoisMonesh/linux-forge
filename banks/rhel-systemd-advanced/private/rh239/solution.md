```bash
grep -n 'LEGACY_DRIFT_RH239' /etc/tmpfiles.d/ing.conf
sed -i 's|LEGACY_DRIFT_RH239|/run/ing|g' /etc/tmpfiles.d/ing.conf
cat /etc/tmpfiles.d/ing.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/ing.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH239`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
