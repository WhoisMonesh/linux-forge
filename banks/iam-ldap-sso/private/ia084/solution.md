```bash
grep -n 'LEGACY_DRIFT_IA084' /etc/krb5.conf.d/cli.conf
sed -i 's|LEGACY_DRIFT_IA084|CLI.INTERNAL|g' /etc/krb5.conf.d/cli.conf
cat /etc/krb5.conf.d/cli.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/cli.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA084`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
