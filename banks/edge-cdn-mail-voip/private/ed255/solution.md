```bash
grep -n 'LEGACY_DRIFT_ED255' /etc/suricata/rules/auth.rules
sed -i 's|LEGACY_DRIFT_ED255|Probe auth|g' /etc/suricata/rules/auth.rules
cat /etc/suricata/rules/auth.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/auth.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED255`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
