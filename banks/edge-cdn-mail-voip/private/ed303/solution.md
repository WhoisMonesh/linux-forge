```bash
grep -n 'LEGACY_DRIFT_ED303' /etc/suricata/rules/job.rules
sed -i 's|LEGACY_DRIFT_ED303|Probe job|g' /etc/suricata/rules/job.rules
cat /etc/suricata/rules/job.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/job.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED303`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
