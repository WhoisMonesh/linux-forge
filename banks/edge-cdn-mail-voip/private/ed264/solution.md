```bash
grep -n 'old_relay_target' /etc/suricata/rules/calc.rules
sed -i 's|old_relay_target|Probe calc|g' /etc/suricata/rules/calc.rules
cat /etc/suricata/rules/calc.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/calc.rules` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
