```bash
grep -n 'deprecated_slo_val' /opt/sre/runbooks/cms.md
sed -i 's|deprecated_slo_val|Runbook: cms|g' /opt/sre/runbooks/cms.md
cat /opt/sre/runbooks/cms.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/cms.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
