```bash
grep -n 'LEGACY_DRIFT_ED006' /etc/postfix/maps/arch.cf
sed -i 's|LEGACY_DRIFT_ED006|arch.corp.internal|g' /etc/postfix/maps/arch.cf
cat /etc/postfix/maps/arch.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/arch.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED006`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
