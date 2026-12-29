```bash
grep -n 'old_relay_target' /etc/suricata/rules/form.rules
sed -i 's|old_relay_target|Probe form|g' /etc/suricata/rules/form.rules
cat /etc/suricata/rules/form.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/form.rules` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
