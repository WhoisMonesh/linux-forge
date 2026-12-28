```bash
grep -n 'LEGACY_DRIFT_SE185' /etc/falco/rules.d/mesh.yaml
sed -i 's|LEGACY_DRIFT_SE185|Detect mesh Shell|g' /etc/falco/rules.d/mesh.yaml
cat /etc/falco/rules.d/mesh.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/mesh.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE185`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
