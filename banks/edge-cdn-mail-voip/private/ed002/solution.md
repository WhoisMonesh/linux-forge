```bash
grep -n 'LEGACY_DRIFT_ED002' /etc/postfix/maps/adm.cf
sed -i 's|LEGACY_DRIFT_ED002|adm.corp.internal|g' /etc/postfix/maps/adm.cf
cat /etc/postfix/maps/adm.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/adm.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED002`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
