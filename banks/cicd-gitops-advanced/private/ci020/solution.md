```bash
mkdir -p /opt/gitops/gitlab/crown
cat <<'EOF' > /opt/gitops/gitlab/crown/.gitlab-ci.yml
stages: [test, build, deploy]
test_crown:
  stage: test
  script:
    - echo testing crown
EOF
```
