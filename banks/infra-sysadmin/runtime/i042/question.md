# Register Static Host argocd.internal

DNS/static resolution for **`argocd.internal`** is pointing to a stale address in `/etc/hosts`.

**Tasks:**
1. Inspect `/etc/hosts` to locate the outdated entry for `argocd.internal`.
2. Update `argocd.internal` to resolve to **`10.20.30.112`**.
3. Confirm with `grep argocd.internal /etc/hosts`.
