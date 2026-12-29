```bash
grep -n 'old_relay_target' /etc/suricata/rules/evt.rules
sed -i 's|old_relay_target|Probe evt|g' /etc/suricata/rules/evt.rules
cat /etc/suricata/rules/evt.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/evt.rules` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
