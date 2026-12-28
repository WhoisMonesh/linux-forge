```bash
mkdir -p /opt/gitops/gitlab/matrix
cat <<'EOF' > /opt/gitops/gitlab/matrix/.gitlab-ci.yml
stages: [test, build, deploy]
test_matrix:
  stage: test
  script:
    - echo testing matrix
EOF
```
