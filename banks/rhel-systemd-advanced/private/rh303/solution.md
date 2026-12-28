```bash
grep -n 'LEGACY_DRIFT_RH303' /etc/udev/rules.d/99-job.rules
sed -i 's|LEGACY_DRIFT_RH303|ID_SERIAL}=="job"|g' /etc/udev/rules.d/99-job.rules
cat /etc/udev/rules.d/99-job.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-job.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH303`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
