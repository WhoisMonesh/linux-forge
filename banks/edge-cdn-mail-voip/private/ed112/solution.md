```bash
grep -n 'LEGACY_DRIFT_ED112' /etc/dovecot/conf.d/90-iam.conf
sed -i 's|LEGACY_DRIFT_ED112|namespace iam|g' /etc/dovecot/conf.d/90-iam.conf
cat /etc/dovecot/conf.d/90-iam.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-iam.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED112`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
