```bash
grep -n 'LEGACY_DRIFT_SE247' /etc/apparmor.d/local/mesh
sed -i 's|LEGACY_DRIFT_SE247|/usr/local/bin/mesh|g' /etc/apparmor.d/local/mesh
cat /etc/apparmor.d/local/mesh
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/mesh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE247`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
