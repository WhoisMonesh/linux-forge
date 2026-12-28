```bash
grep -n 'LEGACY_DRIFT_ED249' /etc/suricata/rules/acct.rules
sed -i 's|LEGACY_DRIFT_ED249|Probe acct|g' /etc/suricata/rules/acct.rules
cat /etc/suricata/rules/acct.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/acct.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED249`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
