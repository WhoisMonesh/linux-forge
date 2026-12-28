```bash
mkdir -p /opt/gitops/gitlab/lantern
cat <<'EOF' > /opt/gitops/gitlab/lantern/.gitlab-ci.yml
stages: [test, build, deploy]
test_lantern:
  stage: test
  script:
    - echo testing lantern
EOF
```
