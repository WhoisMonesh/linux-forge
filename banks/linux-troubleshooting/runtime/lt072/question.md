# Fix Insecure Secret Config Flag (batch)

Host audit / runtime health check flagged an incident related to **`/opt/fix-perm/batch.env`**.

**Tasks:**
1. Inspect `/opt/fix-perm/batch.env` and identify the non-compliant or broken parameter.
2. Update the file cleanly so it enforces **`SECRET_SAFE=1`**.
3. Preserve the surrounding configuration and confirm the fix with `cat /opt/fix-perm/batch.env`.
