```bash
mkdir -p /opt/gitops/gitlab/comet
cat <<'EOF' > /opt/gitops/gitlab/comet/.gitlab-ci.yml
stages: [test, build, deploy]
test_comet:
  stage: test
  script:
    - echo testing comet
EOF
```
