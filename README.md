# Research applications

Domain-level Argo CD app-of-apps for the Suncoast research platform.

The platform bootstrap repository creates the `research-apps` AppProject and
this parent Application. This repository owns only the child Application
definitions; each component repository owns its workload manifests.

## Managed applications

| Application | Repository | Purpose |
| --- | --- | --- |
| `research-data-platform` | `dotcomrow/research-data-platform` | Database, Kafka, Redis, storage, secrets, and network contracts |
| `research-api` | `dotcomrow/research-api` | Authenticated browser-facing research API |
| `research-collection-service` | `dotcomrow/research-collection-service` | Scheduling and source ingestion |
| `research-processing-service` | `dotcomrow/research-processing-service` | AI/deterministic analysis, retrieval, and answers |

The MFE is intentionally absent because it is published through the module
registry and deployed through the Directus managed-application workflow.

## Validate

```sh
./scripts/validate.sh
kubectl apply --dry-run=client -f manifests/
```

Application sync waves create the data platform before runtime services. Each
runtime remains retry-safe because Argo child applications reconcile
independently.

## License

Original work in this repository is licensed under the
[GNU Affero General Public License, version 3 only](LICENSE) (`AGPL-3.0-only`).
Third-party materials and files with separate license notices retain their own terms.
