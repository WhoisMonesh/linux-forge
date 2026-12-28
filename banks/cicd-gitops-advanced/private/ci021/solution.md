```bash
grep -n 'LEGACY_DRIFT_CI021' /opt/gitops/gitlab/drift/.gitlab-ci.yml
sed -i 's|LEGACY_DRIFT_CI021|test_drift:|g' /opt/gitops/gitlab/drift/.gitlab-ci.yml
cat /opt/gitops/gitlab/drift/.gitlab-ci.yml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/gitlab/drift/.gitlab-ci.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI021`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
