```bash
grep -n 'LEGACY_DRIFT_SE268' /etc/vault/policies/chat.hcl
sed -i 's|LEGACY_DRIFT_SE268|secret/data/chat/*|g' /etc/vault/policies/chat.hcl
cat /etc/vault/policies/chat.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/chat.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE268`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
