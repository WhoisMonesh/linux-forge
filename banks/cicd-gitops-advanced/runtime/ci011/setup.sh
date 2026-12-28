#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/beacon
cat <<'EOF' > /opt/gitops/gitlab/beacon/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-beaco | cicd-gitops-advanced/ci011)
stages: [test, build, deploy]
LEGACY_DRIFT_CI011
  stage: test
  script:
    - echo testing beacon
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
