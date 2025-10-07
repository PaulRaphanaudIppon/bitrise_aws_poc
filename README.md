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

Launch lane :

```
bundle exec fastlane {{lane}}
```

Launch lane on a specific platform :

```
bundle exec fastlane android build --env {{dev}}
bundle exec fastlane ios build --env {{dev}}
```

## iOS doc

Flavors : https://docs.flutter.dev/deployment/flavors-ios


## .env example