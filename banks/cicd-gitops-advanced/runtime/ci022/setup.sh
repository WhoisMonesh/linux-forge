#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/echo
cat <<'EOF' > /opt/gitops/gitlab/echo/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-echo | cicd-gitops-advanced/ci022)
stages: [test, build, deploy]
deprecated_ci_target
  stage: test
  script:
    - echo testing echo
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
