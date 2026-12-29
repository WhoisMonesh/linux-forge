```bash
grep -n 'deprecated_slo_val' /opt/sre/gameday/dns.md
sed -i 's|deprecated_slo_val|Game Day: dns|g' /opt/sre/gameday/dns.md
cat /opt/sre/gameday/dns.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/dns.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
