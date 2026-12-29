```bash
grep -n 'old_relay_target' /etc/suricata/rules/bill.rules
sed -i 's|old_relay_target|Probe bill|g' /etc/suricata/rules/bill.rules
cat /etc/suricata/rules/bill.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/bill.rules` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
