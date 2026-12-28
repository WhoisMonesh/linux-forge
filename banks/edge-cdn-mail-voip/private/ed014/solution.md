```bash
grep -n 'LEGACY_DRIFT_ED014' /etc/postfix/maps/bus.cf
sed -i 's|LEGACY_DRIFT_ED014|bus.corp.internal|g' /etc/postfix/maps/bus.cf
cat /etc/postfix/maps/bus.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/bus.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED014`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
