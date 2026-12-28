```bash
grep -n 'LEGACY_DRIFT_RH247' /etc/tmpfiles.d/mesh.conf
sed -i 's|LEGACY_DRIFT_RH247|/run/mesh|g' /etc/tmpfiles.d/mesh.conf
cat /etc/tmpfiles.d/mesh.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/mesh.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH247`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
