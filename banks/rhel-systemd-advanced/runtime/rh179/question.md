# [Change Request] Systemd .slice Cgroup: job (slice)

Production change ticket **CR-1607** requires bringing **`Systemd .slice Cgroup: job (slice)`** back into baseline compliance.

- **Target config:** `/etc/systemd/system/app-job.slice`
- **Required state:** Must enforce **`Description=Slice job`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/systemd/system/app-job.slice` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
