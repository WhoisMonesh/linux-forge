```bash
grep -n 'LEGACY_DRIFT_ED048' /etc/postfix/maps/hook.cf
sed -i 's|LEGACY_DRIFT_ED048|hook.corp.internal|g' /etc/postfix/maps/hook.cf
cat /etc/postfix/maps/hook.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/hook.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED048`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
