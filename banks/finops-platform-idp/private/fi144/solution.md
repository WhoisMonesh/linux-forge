```bash
grep -n 'LEGACY_DRIFT_FI144' /opt/idp/keda/chat.yaml
sed -i 's|LEGACY_DRIFT_FI144|name: chat-scale|g' /opt/idp/keda/chat.yaml
cat /opt/idp/keda/chat.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/chat.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI144`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
