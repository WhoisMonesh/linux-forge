```bash
grep -n 'LEGACY_DRIFT_ED292' /etc/suricata/rules/gql.rules
sed -i 's|LEGACY_DRIFT_ED292|Probe gql|g' /etc/suricata/rules/gql.rules
cat /etc/suricata/rules/gql.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/gql.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED292`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
