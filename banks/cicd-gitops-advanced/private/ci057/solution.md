```bash
mkdir -p /opt/gitops/gitlab/orbit
cat <<'EOF' > /opt/gitops/gitlab/orbit/.gitlab-ci.yml
stages: [test, build, deploy]
test_orbit:
  stage: test
  script:
    - echo testing orbit
EOF
```
