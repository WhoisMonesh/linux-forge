```bash
grep -n 'LEGACY_DRIFT_IA057' /etc/ldap/ldif/kiosk.ldif
sed -i 's|LEGACY_DRIFT_IA057|uid=kiosk,ou=users|g' /etc/ldap/ldif/kiosk.ldif
cat /etc/ldap/ldif/kiosk.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/kiosk.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA057`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
