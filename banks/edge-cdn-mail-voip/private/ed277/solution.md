```bash
grep -n 'LEGACY_DRIFT_ED277' /etc/suricata/rules/dns.rules
sed -i 's|LEGACY_DRIFT_ED277|Probe dns|g' /etc/suricata/rules/dns.rules
cat /etc/suricata/rules/dns.rules
```

**Root cause & fix:** The pre-staged file `/etc/suricata/rules/dns.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED277`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
