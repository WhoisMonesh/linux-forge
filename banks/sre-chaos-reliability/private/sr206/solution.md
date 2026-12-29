```bash
grep -n 'deprecated_slo_val' /opt/sre/runbooks/chat.md
sed -i 's|deprecated_slo_val|Runbook: chat|g' /opt/sre/runbooks/chat.md
cat /opt/sre/runbooks/chat.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/chat.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
