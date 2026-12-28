```bash
grep -n 'LEGACY_DRIFT_FI082' /opt/idp/crossplane/chat.yaml
sed -i 's|LEGACY_DRIFT_FI082|name: chat-db|g' /opt/idp/crossplane/chat.yaml
cat /opt/idp/crossplane/chat.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/chat.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI082`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
