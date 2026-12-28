```bash
grep -n 'LEGACY_DRIFT_IA017' /etc/ldap/ldif/cart.ldif
sed -i 's|LEGACY_DRIFT_IA017|uid=cart,ou=users|g' /etc/ldap/ldif/cart.ldif
cat /etc/ldap/ldif/cart.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/cart.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA017`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
