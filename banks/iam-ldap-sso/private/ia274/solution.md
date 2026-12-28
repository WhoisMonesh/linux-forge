```bash
grep -n 'LEGACY_DRIFT_IA274' /etc/pam.d/custom-cron
sed -i 's|LEGACY_DRIFT_IA274|service: cron|g' /etc/pam.d/custom-cron
cat /etc/pam.d/custom-cron
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-cron` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA274`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
