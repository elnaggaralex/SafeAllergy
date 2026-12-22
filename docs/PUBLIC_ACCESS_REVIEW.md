# Public access review

Repository visibility requires an explicit owner review. These changes prepare the working tree for that review.

## Prepared changes

- Firestore profiles are accessible only to the authenticated owner. Guests can read the catalogue. Client catalogue writes and all unspecified paths are denied.
- Both current `menu_items` and legacy `menuItems` paths support public reads.
- Emulator regression tests exercise catalogue reads, denied mutations, profile ownership, anonymous identities, and unspecified collections and subcollections.
- Local Firebase configuration and generated reports have been removed from the Git index and preserved on disk. Ignore rules cover those files, signing materials, environment variants, and tool output.
- The shared Firebase configuration contains rules, indexes, emulator settings, and Hosting configuration. It excludes personal support contact and project-specific FlutterFire identifiers. Hosting ignores Markdown files so internal development documents are excluded from future Hosting deploys.
- Pull requests run Flutter analysis, unit tests, Firestore emulator tests, and a full available-history Gitleaks scan. Workflows have read-only repository permissions and do not retain checkout credentials.
- Store release jobs require protected refs and the named `testflight` or `google-play` environment. They restore local Firebase files from environment secrets and clean up temporary signing material after execution.
- The README, contribution guide, and security reporting policy describe contributor setup and access boundaries.

## Credential review

Gitleaks 8.30.1 scanned all available local refs and reported 18 initial findings. Twelve were CocoaPods dependency checksums. Six were historical Firebase client API-key occurrences. No privileged credential was identified by this scan.

`.gitleaks.toml` excludes only the known dependency labels with a 40-character hexadecimal checksum in `ios/Podfile.lock`. `.gitleaksignore` records exact commit fingerprints for the six reviewed Firebase client-key occurrences. New commits remain subject to scanning.

The prepared source checkout also passed directory scanning. The local ignored Firebase configuration contains the existing developer setup and is excluded from that public source checkout. Earlier Git history still contains client Firebase configuration. Removing current files does not erase history. No history rewrite was performed.

These client identifiers require review of API restrictions and deployed rules before public access. A secret scan cannot prove the absence of credentials, and this local scan does not cover remote-only refs, Actions logs, artifacts, or GitHub caches.

## Verification

- Static analysis passed in an isolated checkout using the example Firebase options.
- All 30 existing Flutter tests passed in that isolated checkout.
- Git history and prepared-source secret scans passed after the documented exceptions.
- Workflow YAML and JavaScript test syntax were checked.
- All seven Firestore emulator regression tests passed with Firebase CLI 16.0.1 and Java 25.
- The test-tool dependency audit reported seven moderate advisories inherited through Firebase CLI dependencies, with zero high or critical advisories. These packages are confined to the Node-based rules test tooling and are outside the Flutter runtime. The automated suggested full fix would downgrade the Firebase CLI across major versions, so that downgrade was not applied.

## Owner review before changing visibility

- [ ] Review the diff, including the staged removal of generated local files. Earlier onboarding, Makefile, and Android signing work was already present in the working tree.
- [ ] Choose a license and confirm redistribution rights for bundled images, screenshots, third-party content, and seeded catalogue data. A license has not been chosen on the owner's behalf.
- [ ] Confirm that existing support contact details, public legal pages, project identifiers in history, and screenshots are suitable for publication.
- [ ] Inspect the hosted Firestore rules, review these new rules, and deploy them to the intended production project after approval. The local change has not modified hosted access controls.
- [ ] Check API restrictions and quotas for each historical Firebase key. Keep unrelated paid APIs on separate, appropriately restricted keys.
- [ ] Inspect the deployed Cloud Storage policy if Storage is enabled. The current profile code stores image data in the owner's Firestore document. No Storage deployment is included here.
- [ ] Review App Check configuration and production abuse protections.
- [ ] Review the seven moderate advisories in the Firebase rules test tooling and plan dependency updates as compatible upstream fixes become available. Run `npm --prefix test/firestore_rules audit` for current details.
- [ ] Confirm that the GitHub repository remains private. The available GitHub credentials received HTTP 404 for this repository, so current visibility and remote configuration could not be verified.
- [ ] Review all remote branches and tags, Actions logs, artifacts, releases, issues, and pull requests for private information. Fetch available remote refs and rerun the secret scan before publication.
- [ ] Enable GitHub private vulnerability reporting and appropriate secret scanning and push protection. Configure default-branch and release-tag protection rules.
- [ ] Configure the release environments described below, including required reviewers and deployment branch/tag restrictions. A workflow reference alone does not configure environment approval rules.
- [ ] Review the prepared commits before public access. Run the security workflow on the final commit and review its result.

## Release environment setup

Create environments named `testflight` and `google-play`. Require owner approval, prevent self-approval where supported, and limit deployments to the intended protected branch and release tags. Move existing release credentials into the corresponding environment. Repository-level secrets should not duplicate release credentials.

Both environments need `FIREBASE_OPTIONS_DART` containing the full generated Dart configuration. `testflight` also needs `FIREBASE_IOS_PLIST`, and `google-play` needs `FIREBASE_ANDROID_JSON`, each containing the corresponding configuration file as plain text.

The `testflight` environment needs the existing `IOS_P12_BASE64`, `IOS_P12_PASSWORD`, `IOS_PROVISIONING_PROFILE_BASE64`, `KEYCHAIN_PASSWORD`, `APP_STORE_CONNECT_ISSUER_ID`, `APP_STORE_CONNECT_KEY_ID`, and `APP_STORE_CONNECT_KEY_CONTENT` secrets. The `google-play` environment needs `ANDROID_KEYSTORE_BASE64`, `ANDROID_KEYSTORE_PASSWORD`, `ANDROID_KEY_ALIAS`, `ANDROID_KEY_PASSWORD`, and `PLAY_STORE_JSON_KEY`.

The new protected-ref condition skips releases from unprotected refs until the required GitHub rules are configured. Release workflows have not been executed during this preparation.

## Reproduce the secret scan

Install Gitleaks 8.30.1 from its official release and verify its published checksum. From the repository root, scan all available local history.

```sh
gitleaks git --redact --log-opts="--all"
```

To inspect the prepared source, scan a fresh checkout containing only intended public files, using the checked-in Gitleaks configuration. Do not publish a raw scan report containing credential values.
