```bash
grep -n 'LEGACY_DRIFT_ST141' /etc/exports.d/cart.exports
sed -i 's|LEGACY_DRIFT_ST141|/srv/nfs/cart|g' /etc/exports.d/cart.exports
cat /etc/exports.d/cart.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/cart.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST141`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
