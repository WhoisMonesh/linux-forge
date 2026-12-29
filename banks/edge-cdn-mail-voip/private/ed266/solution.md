```bash
grep -n 'old_relay_target' /etc/suricata/rules/cdn.rules
sed -i 's|old_relay_target|Probe cdn|g' /etc/suricata/rules/cdn.rules
cat /etc/suricata/rules/cdn.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/cdn.rules` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
