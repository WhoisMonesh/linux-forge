```bash
grep -n 'LEGACY_DRIFT_ED298' /etc/suricata/rules/iam.rules
sed -i 's|LEGACY_DRIFT_ED298|Probe iam|g' /etc/suricata/rules/iam.rules
cat /etc/suricata/rules/iam.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/iam.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED298`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
