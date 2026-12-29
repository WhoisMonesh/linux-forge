# [Change Request] Systemd .slice Cgroup: acct (slice)

Production change ticket **CR-4922** requires bringing **`Systemd .slice Cgroup: acct (slice)`** back into baseline compliance.

- **Target config:** `/etc/systemd/system/app-acct.slice`
- **Required state:** Must enforce **`Description=Slice acct`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/systemd/system/app-acct.slice` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
