```bash
grep -n 'LEGACY_DRIFT_CI004' /opt/gitops/gitlab/delta/.gitlab-ci.yml
sed -i 's|LEGACY_DRIFT_CI004|test_delta:|g' /opt/gitops/gitlab/delta/.gitlab-ci.yml
cat /opt/gitops/gitlab/delta/.gitlab-ci.yml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/gitlab/delta/.gitlab-ci.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI004`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
