```bash
grep -n 'LEGACY_DRIFT_IA290' /etc/pam.d/custom-geo
sed -i 's|LEGACY_DRIFT_IA290|service: geo|g' /etc/pam.d/custom-geo
cat /etc/pam.d/custom-geo
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-geo` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA290`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
