```bash
grep -n 'LEGACY_DRIFT_IA265' /etc/pam.d/custom-cart
sed -i 's|LEGACY_DRIFT_IA265|service: cart|g' /etc/pam.d/custom-cart
cat /etc/pam.d/custom-cart
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-cart` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA265`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
