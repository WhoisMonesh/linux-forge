```bash
grep -n 'LEGACY_DRIFT_RH209' /etc/tmpfiles.d/cms.conf
sed -i 's|LEGACY_DRIFT_RH209|/run/cms|g' /etc/tmpfiles.d/cms.conf
cat /etc/tmpfiles.d/cms.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/cms.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH209`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
