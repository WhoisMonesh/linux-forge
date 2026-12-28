```bash
mkdir -p /opt/gitops/gitlab/flare
cat <<'EOF' > /opt/gitops/gitlab/flare/.gitlab-ci.yml
stages: [test, build, deploy]
test_flare:
  stage: test
  script:
    - echo testing flare
EOF
```
