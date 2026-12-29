```bash
grep -n 'old_relay_target' /etc/suricata/rules/bus.rules
sed -i 's|old_relay_target|Probe bus|g' /etc/suricata/rules/bus.rules
cat /etc/suricata/rules/bus.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/bus.rules` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
