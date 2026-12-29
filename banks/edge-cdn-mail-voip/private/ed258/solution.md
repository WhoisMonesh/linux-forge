```bash
grep -n 'old_relay_target' /etc/suricata/rules/batch.rules
sed -i 's|old_relay_target|Probe batch|g' /etc/suricata/rules/batch.rules
cat /etc/suricata/rules/batch.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/batch.rules` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
