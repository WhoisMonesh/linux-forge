```bash
grep -n 'old_relay_target' /etc/suricata/rules/cart.rules
sed -i 's|old_relay_target|Probe cart|g' /etc/suricata/rules/cart.rules
cat /etc/suricata/rules/cart.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/cart.rules` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
