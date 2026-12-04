# RB-03 · SSO with Okta and organisation sync

| | |
|---|---|
| **Portal** | AWS Self-Service Portal |
| **Owner** | Platform engineers + identity team |
| **Duration** | 3 days |

## Prerequisites

- RB-01 identity prerequisites.

## Procedure

1. **Okta app (OIDC web):** redirect `https://portal.<domain>/api/auth/okta/handler/frame`; assign `portal-users`; group claim filter `^(team-|portal-)`.
2. **Backstage auth:** `@backstage/plugin-auth-backend-module-okta-provider`, sign-in resolver `emailMatchingUserEntityProfileEmail`.
3. **Org sync:** Okta org entity provider (community `@roadiehq/catalog-backend-module-okta`) or LDAP/SCIM-fed groups — users and
   `team-*` groups become `User`/`Group` entities hourly.
4. **Policies in Okta:** MFA (FIDO2 for admins), device assurance, session lifetime 8 h, ThreatInsight.

## Verification

Assigned user signs in; unassigned user is refused; user's groups appear in the catalog within an hour; admin features need JIT elevation.

## Evidence

PRs and approvals, pipeline/Terraform logs, verification output, change record (ServiceNow).
