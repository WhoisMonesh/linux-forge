```bash
grep -n 'LEGACY_DRIFT_SE268' /etc/apisix/upstreams/chat.yaml
sed -i 's|LEGACY_DRIFT_SE268|id: chat-up|g' /etc/apisix/upstreams/chat.yaml
cat /etc/apisix/upstreams/chat.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/chat.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE268`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
