#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/origin
cat <<'EOF' > /opt/gitops/gitlab/origin/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-origi | cicd-gitops-advanced/ci058)
stages: [test, build, deploy]
deprecated_ci_target
  stage: test
  script:
    - echo testing origin
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
