```bash
sed -i 's|wrong-label|git|g' /opt/k8s-fix/svc-git.yaml
cat /opt/k8s-fix/svc-git.yaml
```

**Why:** Replacing `wrong-label` with `git` restores valid configuration (`app: git`) without duplicating keys or corrupting the file.
