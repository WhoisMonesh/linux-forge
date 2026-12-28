```bash
grep -n 'LEGACY_DRIFT_ED017' /etc/postfix/maps/cart.cf
sed -i 's|LEGACY_DRIFT_ED017|cart.corp.internal|g' /etc/postfix/maps/cart.cf
cat /etc/postfix/maps/cart.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/cart.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED017`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
