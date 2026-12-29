# [Change Request] Systemd .slice Cgroup: cli (slice)

Production change ticket **CR-4739** requires bringing **`Systemd .slice Cgroup: cli (slice)`** back into baseline compliance.

- **Target config:** `/etc/systemd/system/app-cli.slice`
- **Required state:** Must enforce **`Description=Slice cli`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/systemd/system/app-cli.slice` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
