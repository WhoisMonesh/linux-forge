```bash
grep -n 'old_relay_target' /etc/suricata/rules/iam.rules
sed -i 's|old_relay_target|Probe iam|g' /etc/suricata/rules/iam.rules
cat /etc/suricata/rules/iam.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/iam.rules` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
