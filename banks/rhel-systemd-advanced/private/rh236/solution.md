```bash
grep -n 'LEGACY_DRIFT_RH236' /etc/tmpfiles.d/iam.conf
sed -i 's|LEGACY_DRIFT_RH236|/run/iam|g' /etc/tmpfiles.d/iam.conf
cat /etc/tmpfiles.d/iam.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/iam.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH236`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
