```bash
mkdir -p /opt/gitops/gitlab/lens
cat <<'EOF' > /opt/gitops/gitlab/lens/.gitlab-ci.yml
stages: [test, build, deploy]
test_lens:
  stage: test
  script:
    - echo testing lens
EOF
```
