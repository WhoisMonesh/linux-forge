```bash
mkdir -p /opt/gitops/gitlab/lunar
cat <<'EOF' > /opt/gitops/gitlab/lunar/.gitlab-ci.yml
stages: [test, build, deploy]
test_lunar:
  stage: test
  script:
    - echo testing lunar
EOF
```
