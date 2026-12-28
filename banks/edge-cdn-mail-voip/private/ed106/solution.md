```bash
grep -n 'LEGACY_DRIFT_ED106' /etc/dovecot/conf.d/90-gql.conf
sed -i 's|LEGACY_DRIFT_ED106|namespace gql|g' /etc/dovecot/conf.d/90-gql.conf
cat /etc/dovecot/conf.d/90-gql.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-gql.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED106`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
