```bash
grep -n 'old_relay_target' /etc/suricata/rules/core.rules
sed -i 's|old_relay_target|Probe core|g' /etc/suricata/rules/core.rules
cat /etc/suricata/rules/core.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/core.rules` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
