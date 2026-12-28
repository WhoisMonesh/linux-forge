```bash
grep -n 'LEGACY_DRIFT_SR277' /opt/sre/gameday/dns.md
sed -i 's|LEGACY_DRIFT_SR277|Game Day: dns|g' /opt/sre/gameday/dns.md
cat /opt/sre/gameday/dns.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/dns.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR277`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
