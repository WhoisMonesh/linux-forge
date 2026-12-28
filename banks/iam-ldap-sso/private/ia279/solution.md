```bash
grep -n 'LEGACY_DRIFT_IA279' /etc/pam.d/custom-edge
sed -i 's|LEGACY_DRIFT_IA279|service: edge|g' /etc/pam.d/custom-edge
cat /etc/pam.d/custom-edge
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-edge` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA279`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
