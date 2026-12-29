```bash
grep -n 'old_relay_target' /etc/suricata/rules/gw.rules
sed -i 's|old_relay_target|Probe gw|g' /etc/suricata/rules/gw.rules
cat /etc/suricata/rules/gw.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/gw.rules` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
