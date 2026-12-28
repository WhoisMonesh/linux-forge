```bash
grep -n 'LEGACY_DRIFT_IA280' /etc/pam.d/custom-etl
sed -i 's|LEGACY_DRIFT_IA280|service: etl|g' /etc/pam.d/custom-etl
cat /etc/pam.d/custom-etl
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-etl` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA280`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
