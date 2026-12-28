```bash
grep -n 'LEGACY_DRIFT_SE206' /etc/kong/routes/chat.yaml
sed -i 's|LEGACY_DRIFT_SE206|name: chat-svc|g' /etc/kong/routes/chat.yaml
cat /etc/kong/routes/chat.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/chat.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE206`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
