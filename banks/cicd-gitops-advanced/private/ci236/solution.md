```bash
grep -n 'LEGACY_DRIFT_CI236' /opt/gitops/flux/onyx.yaml
sed -i 's|LEGACY_DRIFT_CI236|name: onyx|g' /opt/gitops/flux/onyx.yaml
cat /opt/gitops/flux/onyx.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/onyx.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI236`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
