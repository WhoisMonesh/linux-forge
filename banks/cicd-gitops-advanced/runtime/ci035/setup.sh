#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/horizon
cat <<'EOF' > /opt/gitops/gitlab/horizon/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-horiz | cicd-gitops-advanced/ci035)
stages: [test, build, deploy]
deprecated_ci_target
  stage: test
  script:
    - echo testing horizon
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
