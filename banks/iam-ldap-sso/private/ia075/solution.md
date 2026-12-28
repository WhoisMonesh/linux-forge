```bash
grep -n 'LEGACY_DRIFT_IA075' /etc/krb5.conf.d/boot.conf
sed -i 's|LEGACY_DRIFT_IA075|BOOT.INTERNAL|g' /etc/krb5.conf.d/boot.conf
cat /etc/krb5.conf.d/boot.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/boot.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA075`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
