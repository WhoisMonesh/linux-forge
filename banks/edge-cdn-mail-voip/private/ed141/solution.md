```bash
grep -n 'LEGACY_DRIFT_ED141' /etc/squid/conf.d/cart.conf
sed -i 's|LEGACY_DRIFT_ED141|allow_cart|g' /etc/squid/conf.d/cart.conf
cat /etc/squid/conf.d/cart.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/cart.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED141`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
