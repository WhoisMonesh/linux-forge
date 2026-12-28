```bash
grep -n 'LEGACY_DRIFT_ST079' /etc/mdadm/conf.d/cart.conf
sed -i 's|LEGACY_DRIFT_ST079|/dev/md/cart|g' /etc/mdadm/conf.d/cart.conf
cat /etc/mdadm/conf.d/cart.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/cart.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST079`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
