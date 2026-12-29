```bash
grep -n 'deprecated_k8s_val' /opt/k8s/rolebinding-bind-reader.yaml
sed -i 's|deprecated_k8s_val|kind: RoleBinding|g' /opt/k8s/rolebinding-bind-reader.yaml
cat /opt/k8s/rolebinding-bind-reader.yaml
```

**Root cause & fix:** The pre-staged file `/opt/k8s/rolebinding-bind-reader.yaml` contained a drifted/misconfigured value (`deprecated_k8s_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
