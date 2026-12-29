#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/alpha
cat <<'EOF' > /opt/gitops/gitlab/alpha/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-alpha | cicd-gitops-advanced/ci001)
stages: [test, build, deploy]
deprecated_ci_target
  stage: test
  script:
    - echo testing alpha
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
