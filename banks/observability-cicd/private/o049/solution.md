```bash
grep -n 'LEGACY_DRIFT_O049' /opt/cicd/.github/workflows/rust-cargo-ci.yml
sed -i 's|LEGACY_DRIFT_O049|name: rust-cargo-ci|g' /opt/cicd/.github/workflows/rust-cargo-ci.yml
cat /opt/cicd/.github/workflows/rust-cargo-ci.yml
```

**Root cause & fix:** The pre-staged file `/opt/cicd/.github/workflows/rust-cargo-ci.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_O049`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
