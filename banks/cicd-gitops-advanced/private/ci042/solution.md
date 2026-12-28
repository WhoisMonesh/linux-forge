```bash
grep -n 'LEGACY_DRIFT_CI042' /opt/gitops/gitlab/lattice/.gitlab-ci.yml
sed -i 's|LEGACY_DRIFT_CI042|test_lattice:|g' /opt/gitops/gitlab/lattice/.gitlab-ci.yml
cat /opt/gitops/gitlab/lattice/.gitlab-ci.yml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/gitlab/lattice/.gitlab-ci.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI042`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
