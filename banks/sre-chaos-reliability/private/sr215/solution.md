```bash
grep -n 'LEGACY_DRIFT_SR215' /opt/sre/runbooks/dns.md
sed -i 's|LEGACY_DRIFT_SR215|Runbook: dns|g' /opt/sre/runbooks/dns.md
cat /opt/sre/runbooks/dns.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/dns.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR215`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
