```bash
grep -n 'LEGACY_DRIFT_RH225' /etc/tmpfiles.d/flow.conf
sed -i 's|LEGACY_DRIFT_RH225|/run/flow|g' /etc/tmpfiles.d/flow.conf
cat /etc/tmpfiles.d/flow.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/flow.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH225`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
