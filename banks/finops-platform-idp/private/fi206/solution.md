```bash
grep -n 'LEGACY_DRIFT_FI206' /opt/idp/karpenter/chat.yaml
sed -i 's|LEGACY_DRIFT_FI206|name: pool-chat|g' /opt/idp/karpenter/chat.yaml
cat /opt/idp/karpenter/chat.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/chat.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI206`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
