```bash
grep -n 'LEGACY_DRIFT_IA022' /etc/ldap/ldif/cli.ldif
sed -i 's|LEGACY_DRIFT_IA022|uid=cli,ou=users|g' /etc/ldap/ldif/cli.ldif
cat /etc/ldap/ldif/cli.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/cli.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA022`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
