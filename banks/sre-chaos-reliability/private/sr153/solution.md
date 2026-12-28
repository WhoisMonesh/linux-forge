```bash
grep -n 'LEGACY_DRIFT_SR153' /opt/sre/budgets/dns.yaml
sed -i 's|LEGACY_DRIFT_SR153|service: dns|g' /opt/sre/budgets/dns.yaml
cat /opt/sre/budgets/dns.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/dns.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR153`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
