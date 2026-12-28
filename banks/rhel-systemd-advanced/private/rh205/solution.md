```bash
grep -n 'LEGACY_DRIFT_RH205' /etc/tmpfiles.d/cert.conf
sed -i 's|LEGACY_DRIFT_RH205|/run/cert|g' /etc/tmpfiles.d/cert.conf
cat /etc/tmpfiles.d/cert.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/cert.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH205`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
