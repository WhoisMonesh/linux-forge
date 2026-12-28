```bash
grep -n 'LEGACY_DRIFT_IA078' /etc/krb5.conf.d/calc.conf
sed -i 's|LEGACY_DRIFT_IA078|CALC.INTERNAL|g' /etc/krb5.conf.d/calc.conf
cat /etc/krb5.conf.d/calc.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/calc.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA078`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
