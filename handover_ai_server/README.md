# HandoverAI Server

The Serverpod 4.2.0 backend stores authenticated handovers, extracted tasks, and
risks in PostgreSQL. Each record is scoped to the signed-in Serverpod user.

Start the local development stack from the repository root:

```sh
serverpod start
```

The runner applies pending development migrations. The test suite uses its own
embedded PostgreSQL database:

```sh
cd handover_ai_server
dart test
```

## Serverpod Cloud

Serverpod Cloud is the deployment target. Create or link the Cloud project from
this package with `serverpod cloud launch` (or `serverpod cloud project link`).
That account-specific step generates `scloud.yaml`; commit it before using the
repository's Cloud deployment workflow. Do not copy a project ID or API URL
from another deployment.

For GitHub Actions, create a Serverpod Cloud personal access token and save it
as the repository secret `SERVERPOD_CLOUD_TOKEN`. The existing workflow deploys
the `deploy` branch or can be run manually; see the
[official Serverpod Cloud CI guide](https://docs.serverpod.dev/cloud/guides/deploy-from-ci-with-github-actions).

The Flutter web app obtains the API URL from the server's
`/assets/assets/config.json` runtime route, which reflects the deployed
Serverpod API configuration. For a standalone Flutter web build, set
`--dart-define=SERVER_URL=<deployed-api-url>`; do not commit a deployment URL
or credentials into `assets/config.json`.
