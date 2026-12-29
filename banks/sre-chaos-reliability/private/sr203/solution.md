```bash
grep -n 'deprecated_slo_val' /opt/sre/runbooks/cart.md
sed -i 's|deprecated_slo_val|Runbook: cart|g' /opt/sre/runbooks/cart.md
cat /opt/sre/runbooks/cart.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/cart.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
