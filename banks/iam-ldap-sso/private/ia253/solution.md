```bash
grep -n 'LEGACY_DRIFT_IA253' /etc/pam.d/custom-app
sed -i 's|LEGACY_DRIFT_IA253|service: app|g' /etc/pam.d/custom-app
cat /etc/pam.d/custom-app
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-app` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA253`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
