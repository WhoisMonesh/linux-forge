# Fix Broken fstab AutoMount Option (docs)

Host audit / runtime health check flagged an incident related to **`/etc/fstab.d/fix-docs.conf`**.

**Tasks:**
1. Inspect `/etc/fstab.d/fix-docs.conf` and identify the non-compliant or broken parameter.
2. Update the file cleanly so it enforces **`defaults,nofail`**.
3. Preserve the surrounding configuration and confirm the fix with `cat /etc/fstab.d/fix-docs.conf`.
