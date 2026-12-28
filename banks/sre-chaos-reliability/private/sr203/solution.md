```bash
grep -n 'LEGACY_DRIFT_SR203' /opt/sre/runbooks/cart.md
sed -i 's|LEGACY_DRIFT_SR203|Runbook: cart|g' /opt/sre/runbooks/cart.md
cat /opt/sre/runbooks/cart.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/cart.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR203`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
