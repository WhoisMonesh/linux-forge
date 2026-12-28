```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-acct.yaml
sed -i 's|wrong-label|acct|g' /opt/k8s-fix/svc-acct.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `acct` restores valid configuration (`app: acct`) without duplicating keys or corrupting the file.
