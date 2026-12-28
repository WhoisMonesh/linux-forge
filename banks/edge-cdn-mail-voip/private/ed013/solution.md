```bash
grep -n 'LEGACY_DRIFT_ED013' /etc/postfix/maps/boot.cf
sed -i 's|LEGACY_DRIFT_ED013|boot.corp.internal|g' /etc/postfix/maps/boot.cf
cat /etc/postfix/maps/boot.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/boot.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED013`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
