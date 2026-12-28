```bash
mkdir -p /opt/gitops/gitlab/legacy
cat <<'EOF' > /opt/gitops/gitlab/legacy/.gitlab-ci.yml
stages: [test, build, deploy]
test_legacy:
  stage: test
  script:
    - echo testing legacy
EOF
```
