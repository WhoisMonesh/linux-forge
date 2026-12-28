```bash
grep -n 'LEGACY_DRIFT_IA268' /etc/pam.d/custom-chat
sed -i 's|LEGACY_DRIFT_IA268|service: chat|g' /etc/pam.d/custom-chat
cat /etc/pam.d/custom-chat
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-chat` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA268`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
