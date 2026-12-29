```bash
grep -n 'old_relay_target' /etc/suricata/rules/gql.rules
sed -i 's|old_relay_target|Probe gql|g' /etc/suricata/rules/gql.rules
cat /etc/suricata/rules/gql.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/gql.rules` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
