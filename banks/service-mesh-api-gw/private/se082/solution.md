```bash
grep -n 'LEGACY_DRIFT_SE082' /opt/mesh/mtls/pa-chat.yaml
sed -i 's|LEGACY_DRIFT_SE082|name: chat-strict|g' /opt/mesh/mtls/pa-chat.yaml
cat /opt/mesh/mtls/pa-chat.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/mtls/pa-chat.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE082`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
