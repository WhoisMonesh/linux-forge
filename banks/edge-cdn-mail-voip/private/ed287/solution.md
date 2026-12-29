```bash
grep -n 'old_relay_target' /etc/suricata/rules/flow.rules
sed -i 's|old_relay_target|Probe flow|g' /etc/suricata/rules/flow.rules
cat /etc/suricata/rules/flow.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/flow.rules` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
