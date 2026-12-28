```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-git.yaml
sed -i 's|wrong-label|git|g' /opt/k8s-fix/svc-git.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `git` restores valid configuration (`app: git`) without duplicating keys or corrupting the file.
