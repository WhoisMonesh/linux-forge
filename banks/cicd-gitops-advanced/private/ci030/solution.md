```bash
mkdir -p /opt/gitops/gitlab/fusion
cat <<'EOF' > /opt/gitops/gitlab/fusion/.gitlab-ci.yml
stages: [test, build, deploy]
test_fusion:
  stage: test
  script:
    - echo testing fusion
EOF
```
