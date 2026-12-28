```bash
grep -n 'LEGACY_DRIFT_FI236' /opt/idp/karpenter/iam.yaml
sed -i 's|LEGACY_DRIFT_FI236|name: pool-iam|g' /opt/idp/karpenter/iam.yaml
cat /opt/idp/karpenter/iam.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/iam.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI236`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
