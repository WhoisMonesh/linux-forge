```bash
mkdir -p /opt/gitops/gitlab/glide
cat <<'EOF' > /opt/gitops/gitlab/glide/.gitlab-ci.yml
stages: [test, build, deploy]
test_glide:
  stage: test
  script:
    - echo testing glide
EOF
```
