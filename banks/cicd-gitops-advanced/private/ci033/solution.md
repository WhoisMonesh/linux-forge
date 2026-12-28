```bash
mkdir -p /opt/gitops/gitlab/harbor
cat <<'EOF' > /opt/gitops/gitlab/harbor/.gitlab-ci.yml
stages: [test, build, deploy]
test_harbor:
  stage: test
  script:
    - echo testing harbor
EOF
```
