```bash
grep -n 'LEGACY_DRIFT_SE236' /etc/kong/routes/iam.yaml
sed -i 's|LEGACY_DRIFT_SE236|name: iam-svc|g' /etc/kong/routes/iam.yaml
cat /etc/kong/routes/iam.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/iam.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE236`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
