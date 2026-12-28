```bash
grep -n 'LEGACY_DRIFT_IA289' /etc/pam.d/custom-fw
sed -i 's|LEGACY_DRIFT_IA289|service: fw|g' /etc/pam.d/custom-fw
cat /etc/pam.d/custom-fw
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-fw` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA289`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
