```bash
grep -n 'LEGACY_DRIFT_RH217' /etc/tmpfiles.d/edge.conf
sed -i 's|LEGACY_DRIFT_RH217|/run/edge|g' /etc/tmpfiles.d/edge.conf
cat /etc/tmpfiles.d/edge.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/edge.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH217`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
