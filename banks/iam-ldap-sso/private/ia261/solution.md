```bash
grep -n 'LEGACY_DRIFT_IA261' /etc/pam.d/custom-boot
sed -i 's|LEGACY_DRIFT_IA261|service: boot|g' /etc/pam.d/custom-boot
cat /etc/pam.d/custom-boot
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-boot` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA261`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
