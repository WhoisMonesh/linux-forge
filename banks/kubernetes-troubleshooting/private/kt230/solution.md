```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-gql.yaml
sed -i 's|wrong-label|gql|g' /opt/k8s-fix/svc-gql.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `gql` restores valid configuration (`app: gql`) without duplicating keys or corrupting the file.
