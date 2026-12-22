# Security

## Report a vulnerability

Use this repository's Security tab to report a vulnerability privately when private vulnerability reporting is enabled. Otherwise, contact the maintainer through an established private channel. Include the affected commit, reproduction steps using synthetic data, and the expected access boundary. Remove credentials and personal or health information from reports.

Avoid posting exploitable findings or credentials in public issues or pull requests. The project is under development and has no guaranteed response time or supported release policy yet.

## Credential handling

Keep service account credentials, signing keys, store upload credentials, and environment files outside version control. GitHub release credentials belong in the relevant protected environment. Never give privileged credentials to a Flutter client.

Firebase client configuration contains public identifiers. Restrict API keys to their intended services and application identities, enforce Firestore and any enabled Storage rules, and review App Check before exposing a production backend. Ignoring a file does not remove its previous versions from Git history.

If an actual secret is committed, revoke or rotate it first. Review affected history, logs, artifacts, and external copies before deciding whether history cleanup is required. Coordinate any history rewrite with repository collaborators.

## Rules and deployment

`firestore.rules` allows public catalogue reads and owner-only profile access. All catalogue writes and unspecified paths are denied to client SDKs. Trusted Admin SDK processes use IAM and bypass these rules.

Run the emulator regression tests before changing rules. Review and deploy rules explicitly to the intended project. A committed rules file changes no hosted access controls until deployed. Cloud Storage is not currently used by the profile implementation, which stores image data in the owner's Firestore document. Review the deployed Storage policy separately if that service is enabled.
