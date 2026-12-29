```bash
grep -n 'old_relay_target' /etc/suricata/rules/kiosk.rules
sed -i 's|old_relay_target|Probe kiosk|g' /etc/suricata/rules/kiosk.rules
cat /etc/suricata/rules/kiosk.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/kiosk.rules` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
