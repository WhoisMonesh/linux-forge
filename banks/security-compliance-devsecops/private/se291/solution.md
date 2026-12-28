```bash
grep -n 'LEGACY_DRIFT_SE291' /etc/vault/policies/git.hcl
sed -i 's|LEGACY_DRIFT_SE291|secret/data/git/*|g' /etc/vault/policies/git.hcl
cat /etc/vault/policies/git.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/git.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE291`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
