# Lab L4 · Task Navigation

Flutter lab for COE67-332. Home opens Add and receives a new `Task`. Home passes the selected `Task` to Detail and marks it done when Detail returns `true`. Back returns `null` and preserves the list.

```sh
flutter pub get
flutter test
flutter run
```

Select an Android emulator to observe `onPause` when sending the app to the background with Detail open. The widget test exercises the same lifecycle sequence with simulated app states.
