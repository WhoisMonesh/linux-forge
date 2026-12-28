```bash
grep -n 'LEGACY_DRIFT_SE144' /etc/envoy/clusters/chat.yaml
sed -i 's|LEGACY_DRIFT_SE144|name: chat_cluster|g' /etc/envoy/clusters/chat.yaml
cat /etc/envoy/clusters/chat.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/chat.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE144`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
