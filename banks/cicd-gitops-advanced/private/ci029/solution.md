```bash
grep -n 'legacy_runner_stage' /opt/gitops/gitlab/frost/.gitlab-ci.yml
sed -i 's|legacy_runner_stage|test_frost:|g' /opt/gitops/gitlab/frost/.gitlab-ci.yml
cat /opt/gitops/gitlab/frost/.gitlab-ci.yml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/gitlab/frost/.gitlab-ci.yml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
