# Fix Service Selector Mismatch (git)

Service **`git-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-git.yaml` points to `wrong-label` instead of `git`.

Update the selector so it reads `app: git`.
