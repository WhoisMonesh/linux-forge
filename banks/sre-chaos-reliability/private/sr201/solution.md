```bash
grep -n 'deprecated_slo_val' /opt/sre/runbooks/cache.md
sed -i 's|deprecated_slo_val|Runbook: cache|g' /opt/sre/runbooks/cache.md
cat /opt/sre/runbooks/cache.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/cache.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
