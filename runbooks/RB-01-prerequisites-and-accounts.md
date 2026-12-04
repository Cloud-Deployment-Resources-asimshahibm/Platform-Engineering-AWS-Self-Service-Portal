# RB-01 · Prerequisites, accounts and integrations inventory

| | |
|---|---|
| **Portal** | AWS Self-Service Portal |
| **Owner** | Portal product manager |
| **Duration** | 1 week |

## Prerequisites

- [AWS Developer Platform](https://github.com/Cloud-Deployment-Resources-asimshahibm/Platform-Engineering-AWS-Developer-Platform) RB-01–RB-08 complete (landing zone, identity, CI/CD, runtime, GitOps).

## Procedure

1. **Domain and certificates:** `portal.<domain>` (prod), `portal-staging.<domain>`; certificates from ACM.
2. **Identity:** Okta application for the portal (OIDC), groups `portal-users`, `portal-admins` (admins via JIT only).
3. **GitHub:** GitHub OAuth App (user tokens for templates) and GitHub App (read-only catalog discovery); install on the org.
4. **Integration accounts (least privilege, tokens to Vault / AWS Secrets Manager):** HCP Terraform team token; ServiceNow integration user
   (roles: change create/read, GRC exception create, CMDB read); Datadog read-only API + application key; PagerDuty read-only key;
   SonarQube, Snyk and Wiz read tokens; Jira/Confluence service account (read).
5. **Inventory sheet** (owner, scope, expiry, rotation) for every credential → RB-10 rotation schedule.
6. **Repositories:** `portal` (app), `portal-templates` (templates + skeletons), `catalog` (domains/systems/groups overrides), `gitops-platform` (deployment).

## Evidence

PRs and approvals, pipeline/Terraform logs, verification output, change record (ServiceNow).
