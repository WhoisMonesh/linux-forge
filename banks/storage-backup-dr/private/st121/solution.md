```bash
grep -n 'LEGACY_DRIFT_ST121' /etc/mdadm/conf.d/mail.conf
sed -i 's|LEGACY_DRIFT_ST121|/dev/md/mail|g' /etc/mdadm/conf.d/mail.conf
cat /etc/mdadm/conf.d/mail.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/mail.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST121`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
