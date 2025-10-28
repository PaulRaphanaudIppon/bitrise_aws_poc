# fastlane_ci_cd

A new Flutter project.

## Fastlane installation

```
gem install bundler
```

Add Gemfile at project root :

```
bundle install
```

Update dependancies :

```
bundle update
```

## Fastlane set up

- Create a fastlane folder
- Create a Fastfile with all lanes, in fastlane folder
- (Create an Appfile in the same folder for ids (Apple ID + bundle ID) ?)

## Setup Firebase App Distribution

Create project on Firebase console

Setup project :
- firebase login
- dart pub global activate flutterfire_cli
- flutterfire configure (--project=golf-by-ippon-dev --> used to link to existing project)
- flutter pub add firebase_core
- flutterfire configure (to check if already configurated)
- Add following code in main.dart :
    ```dart
    WidgetsFlutterBinding.ensureInitialized();
    await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
    ```
- Add library on fastlane by runing this command at project root :
    ```
    fastlane add_plugin firebase_app_distribution
    ```
    (if it says : Should fastlane modify the Gemfile at path '/Users/aymeric/Projects/fastlane-ci-cd/Gemfile' for you? --> yes)


## How to use lanes

Launch a lane :

```
bundle exec fastlane {{lane}}
```

Launch a lane for a specific platform :

```
bundle exec fastlane android build --env {{dev}}
bundle exec fastlane ios build --env {{dev}}
```

# Available options for deploy lanes

- version : force next version => ex: 1.2.0(2)
- bump : to tell which type of update it is => major, minor, patch
- target (only for iOS => app_distrib, app_store_connect)


## iOS doc

Flavors : https://docs.flutter.dev/deployment/flavors-ios

# Signing

- Create Bundle Identifier (for example: fr.ippon.fastlane-ci-cd) at https://developer.apple.com/account/resources/identifiers/list
- Create app on App Store Connect using Bundle Identifier
- Get Distribution Certificate (double click on it to install on Mac)
- For a Flutter project :
    - Create an export_options_{env}.plist file for each environment :
    ```plist
        <?xml version="1.0" encoding="UTF-8"?>
        <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
        <plist version="1.0">
        <dict>
            <key>method</key>
            <string>app-store</string>
            <key>signingStyle</key>
            <string>automatic</string>
            <key>provisioningProfiles</key>
            <dict>
                <key>fr.ippon.fastlane-ci-cd</key>
                <string>Fastlane CI CD (fr.ippon.fastlane-ci-cd)</string>
            </dict>
            <key>teamID</key>
            <string>254M6TE7EY</string>
        </dict>
        </plist>
    ```


## .env example
```
FLAVOR=dev
SCHEME=dev

FIREBASE_APP_ANDROID={android_app_id} --> to find on Firebase console
FIREBASE_APP_IOS={ios_app_id} --> to find on Firebase console

APP_STORE_TESTER_GROUP=Testers
```

## .env.secret example
```
FIREBASE_CLI_TOKEN=...
APP_STORE_CONNECT_KEY_ID=...
APP_STORE_CONNECT_ISSUER_ID=...
APP_STORE_CONNECT_KEY_CONTENT="-----BEGIN PRIVATE KEY-----
...
-----END PRIVATE KEY-----"
```