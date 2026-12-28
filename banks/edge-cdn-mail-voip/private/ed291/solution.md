```bash
grep -n 'LEGACY_DRIFT_ED291' /etc/suricata/rules/git.rules
sed -i 's|LEGACY_DRIFT_ED291|Probe git|g' /etc/suricata/rules/git.rules
cat /etc/suricata/rules/git.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/git.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED291`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
