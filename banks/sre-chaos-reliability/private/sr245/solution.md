```bash
grep -n 'deprecated_slo_val' /opt/sre/runbooks/mail.md
sed -i 's|deprecated_slo_val|Runbook: mail|g' /opt/sre/runbooks/mail.md
cat /opt/sre/runbooks/mail.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/mail.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
