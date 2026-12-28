```bash
grep -n 'LEGACY_DRIFT_ED265' /etc/suricata/rules/cart.rules
sed -i 's|LEGACY_DRIFT_ED265|Probe cart|g' /etc/suricata/rules/cart.rules
cat /etc/suricata/rules/cart.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/cart.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED265`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
