```bash
grep -n 'LEGACY_DRIFT_IA307' /etc/pam.d/custom-mail
sed -i 's|LEGACY_DRIFT_IA307|service: mail|g' /etc/pam.d/custom-mail
cat /etc/pam.d/custom-mail
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-mail` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA307`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
