```bash
mkdir -p /opt/gitops/gitlab/oxide
cat <<'EOF' > /opt/gitops/gitlab/oxide/.gitlab-ci.yml
stages: [test, build, deploy]
test_oxide:
  stage: test
  script:
    - echo testing oxide
EOF
```
