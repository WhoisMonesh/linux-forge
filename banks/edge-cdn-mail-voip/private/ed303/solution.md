```bash
grep -n 'old_relay_target' /etc/suricata/rules/job.rules
sed -i 's|old_relay_target|Probe job|g' /etc/suricata/rules/job.rules
cat /etc/suricata/rules/job.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/job.rules` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
