# pawleaf

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.


## Chosen data path

**Path A: Drift (local database).** PawLeaf stores user-created pet and plant records on the device and can work offline.

## Data Map

| Screen | Data it shows or changes | Source | Operations / status |
|---|---|---|---|
| Home | Pet and plant list | Drift | Read — implemented |
| Add / Edit pet or plant | Name, type, species, notes and dates | Drift | Add, Update — implemented |
| Item Detail | Selected pet or plant | Drift | Read, Delete — implemented |
| Reminders | Reminder schedule and completion state | Sample/in-memory data | Home task — not yet migrated |
| Add / Edit Reminder | Reminder fields | Sample/in-memory data | Home task — not yet migrated |
| Care Log | Care entries | Sample data | Home task — not yet migrated |
| Photo Timeline | Photo metadata | Sample data | Home task — not yet migrated |
| Discover / Species Care | Reference species information | Bundled reference data | Static reference content |
| Settings / Login | UI/preferences and authentication screens | Existing UI | No user-data repository currently connected |