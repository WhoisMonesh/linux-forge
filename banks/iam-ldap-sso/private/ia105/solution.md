```bash
grep -n 'LEGACY_DRIFT_IA105' /etc/krb5.conf.d/git.conf
sed -i 's|LEGACY_DRIFT_IA105|GIT.INTERNAL|g' /etc/krb5.conf.d/git.conf
cat /etc/krb5.conf.d/git.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/git.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA105`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
