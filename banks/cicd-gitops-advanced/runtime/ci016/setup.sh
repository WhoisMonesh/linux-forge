#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/cloud
cat <<'EOF' > /opt/gitops/gitlab/cloud/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-cloud | cicd-gitops-advanced/ci016)
stages: [test, build, deploy]
LEGACY_DRIFT_CI016
  stage: test
  script:
    - echo testing cloud
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
