```bash
grep -n 'deprecated_slo_val' /opt/sre/runbooks/iam.md
sed -i 's|deprecated_slo_val|Runbook: iam|g' /opt/sre/runbooks/iam.md
cat /opt/sre/runbooks/iam.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/iam.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
