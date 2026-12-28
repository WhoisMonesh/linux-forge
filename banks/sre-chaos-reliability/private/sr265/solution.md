```bash
grep -n 'LEGACY_DRIFT_SR265' /opt/sre/gameday/cart.md
sed -i 's|LEGACY_DRIFT_SR265|Game Day: cart|g' /opt/sre/gameday/cart.md
cat /opt/sre/gameday/cart.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/cart.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR265`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
