# [Change Request] GitHub Actions Workflow: rust-cargo-ci

Production change ticket **CR-5908** requires bringing **`GitHub Actions Workflow: rust-cargo-ci`** back into baseline compliance.

- **Target config:** `/opt/cicd/.github/workflows/rust-cargo-ci.yml`
- **Required state:** Must enforce **`name: rust-cargo-ci`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/cicd/.github/workflows/rust-cargo-ci.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
