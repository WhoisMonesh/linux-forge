```bash
sed -i 's|wrong-label|gql|g' /opt/k8s-fix/svc-gql.yaml
cat /opt/k8s-fix/svc-gql.yaml
```

**Why:** Replacing `wrong-label` with `gql` restores valid configuration (`app: gql`) without duplicating keys or corrupting the file.
