```bash
grep -n 'legacy_group_ia141' /etc/sssd/conf.d/cart.conf
sed -i 's|legacy_group_ia141|[domain/cart.internal]|g' /etc/sssd/conf.d/cart.conf
chmod 0600 /etc/sssd/conf.d/cart.conf
cat /etc/sssd/conf.d/cart.conf
```

**Root cause & fix:** The pre-staged file `/etc/sssd/conf.d/cart.conf` contained a drifted/misconfigured value (`legacy_group_ia141`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
