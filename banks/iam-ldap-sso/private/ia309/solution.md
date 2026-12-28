```bash
grep -n 'LEGACY_DRIFT_IA309' /etc/pam.d/custom-mesh
sed -i 's|LEGACY_DRIFT_IA309|service: mesh|g' /etc/pam.d/custom-mesh
cat /etc/pam.d/custom-mesh
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-mesh` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA309`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
