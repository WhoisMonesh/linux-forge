```bash
grep -n 'old_relay_target' /etc/suricata/rules/data.rules
sed -i 's|old_relay_target|Probe data|g' /etc/suricata/rules/data.rules
cat /etc/suricata/rules/data.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/data.rules` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
