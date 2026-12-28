```bash
mkdir -p /opt/gitops/gitlab/gamma
cat <<'EOF' > /opt/gitops/gitlab/gamma/.gitlab-ci.yml
stages: [test, build, deploy]
test_gamma:
  stage: test
  script:
    - echo testing gamma
EOF
```
