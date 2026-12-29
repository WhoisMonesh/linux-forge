```bash
grep -n 'old_relay_target' /etc/suricata/rules/key.rules
sed -i 's|old_relay_target|Probe key|g' /etc/suricata/rules/key.rules
cat /etc/suricata/rules/key.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/key.rules` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
