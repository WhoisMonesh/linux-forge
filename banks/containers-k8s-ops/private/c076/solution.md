```bash
grep -n 'probes_unconfigured' /opt/k8s/role-pod-reader.yaml
sed -i 's|probes_unconfigured|kind: Role|g' /opt/k8s/role-pod-reader.yaml
cat /opt/k8s/role-pod-reader.yaml
```

**Root cause & fix:** The pre-staged file `/opt/k8s/role-pod-reader.yaml` contained a drifted/misconfigured value (`probes_unconfigured`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
