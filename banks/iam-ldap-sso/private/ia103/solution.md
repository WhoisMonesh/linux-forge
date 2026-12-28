```bash
grep -n 'LEGACY_DRIFT_IA103' /etc/krb5.conf.d/fw.conf
sed -i 's|LEGACY_DRIFT_IA103|FW.INTERNAL|g' /etc/krb5.conf.d/fw.conf
cat /etc/krb5.conf.d/fw.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/fw.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA103`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
