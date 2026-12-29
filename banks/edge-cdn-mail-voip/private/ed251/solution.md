```bash
grep -n 'old_relay_target' /etc/suricata/rules/alert.rules
sed -i 's|old_relay_target|Probe alert|g' /etc/suricata/rules/alert.rules
cat /etc/suricata/rules/alert.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/alert.rules` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
