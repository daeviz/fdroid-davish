# Davish for F-Droid

An [F-Droid](https://f-droid.org) repository with [Davish](https://davish.app) for Android. It serves the same signed APKs as [Davish's GitHub releases](https://github.com/2hjaito/davish/releases), so F-Droid tells you about new versions. It also updates a Davish you installed from an APK: the signature is the same.

## Add it

On the phone, with F-Droid installed, open:

**[Add the Davish repository](https://fdroid.link/#https://daeviz.github.io/fdroid-davish/repo?fingerprint=5670731583454E2C5FCC6BA112C8C4BA4F00680D8162C080A2ABCD3FEE8E64D8)**

Or in F-Droid go to **Settings → Repositories → +** and enter:

```text
https://daeviz.github.io/fdroid-davish/repo?fingerprint=5670731583454E2C5FCC6BA112C8C4BA4F00680D8162C080A2ABCD3FEE8E64D8
```

Then search for Davish. It needs Android 8 or later on a 64-bit device.

This is the project's own repository, not f-droid.org: the APKs are built by Davish's release workflow, not by F-Droid.

## How it works

Davish's release workflow starts `.github/workflows/publish.yml` after each release, and it also looks for a missed one once a day. It downloads the APKs of the three newest releases that have one, refuses any not signed with Davish's Android key (`AllowedAPKSigningKeys` in `metadata/app.davish.mobile.yml`), signs the index and publishes it to GitHub Pages. To publish at once, run the workflow by hand.

The index has its own key, separate from the APKs' key, in two Actions secrets:

| Secret | What |
|---|---|
| `FDROID_KEYSTORE_B64` | the PKCS12 keystore, base64 |
| `FDROID_KEYSTORE_PASSWORD` | its password |

Keep a backup of both. If the key is lost or replaced, everyone has to remove the repository and add it again.
