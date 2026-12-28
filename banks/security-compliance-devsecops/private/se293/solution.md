```bash
grep -n 'LEGACY_DRIFT_SE293' /etc/vault/policies/grpc.hcl
sed -i 's|LEGACY_DRIFT_SE293|secret/data/grpc/*|g' /etc/vault/policies/grpc.hcl
cat /etc/vault/policies/grpc.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/grpc.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE293`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
