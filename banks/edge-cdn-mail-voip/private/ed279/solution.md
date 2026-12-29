```bash
grep -n 'old_relay_target' /etc/suricata/rules/edge.rules
sed -i 's|old_relay_target|Probe edge|g' /etc/suricata/rules/edge.rules
cat /etc/suricata/rules/edge.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/edge.rules` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
