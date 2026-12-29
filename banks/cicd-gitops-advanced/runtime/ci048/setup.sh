#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/mercury
cat <<'EOF' > /opt/gitops/gitlab/mercury/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-mercu | cicd-gitops-advanced/ci048)
stages: [test, build, deploy]
deprecated_ci_target
  stage: test
  script:
    - echo testing mercury
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
