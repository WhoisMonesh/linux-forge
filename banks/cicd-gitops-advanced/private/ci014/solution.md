```bash
mkdir -p /opt/gitops/gitlab/cedar
cat <<'EOF' > /opt/gitops/gitlab/cedar/.gitlab-ci.yml
stages: [test, build, deploy]
test_cedar:
  stage: test
  script:
    - echo testing cedar
EOF
```
