```bash
grep -n 'LEGACY_DRIFT_IA256' /etc/pam.d/custom-auto
sed -i 's|LEGACY_DRIFT_IA256|service: auto|g' /etc/pam.d/custom-auto
cat /etc/pam.d/custom-auto
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-auto` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA256`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
