```bash
grep -n 'LEGACY_DRIFT_IA303' /etc/pam.d/custom-job
sed -i 's|LEGACY_DRIFT_IA303|service: job|g' /etc/pam.d/custom-job
cat /etc/pam.d/custom-job
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-job` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA303`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
