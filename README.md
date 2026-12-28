# UUIDBar

UUIDBar is a sample application of [SwiftDuet](https://github.com/SwiftDuet/SwiftDuet): a status item with a popover that shows a UUID, generates another and copies it. On Windows, the popover is a window beside the icon, in Fósforo VFD's style. Its model is a dynamic library, in a package of its own, so that `sd-cli bundle`'s handling of libraries has a sample.

## Structure

```text
README.md
Package.swift
Distribute.yaml                  the profiles of sd-cli bundle, for macOS, Windows and Linux
Artwork/Icon/Icon.png            the application's icon
Distributables/                  where sd-cli bundle puts what it makes (not committed)
.github/workflows/Distribute.yml CI: makes the distributables of the Mac, Windows and Linux profiles, as zips
Documentation/
Sources/UUIDBar/                 the application
Sources/UUIDBar/Frontend/        the page of the popover, which the application uses by bundle, and its generated module
Sources/UUIDBar/Icons/           the icons of the status item, which the application loads at run time
Sources/SDBundlerMailbox/        receives the identity that sd-cli bundle writes in AppIdentity.swift
Tests/UUIDBarTests/              tests of the model, and of the popover's window with TestPage, without a screen
UUIDModel/                       the model, a dynamic library in a package of its own
Scripts/                         see Scripts/README.md
```

The organisation follows SwiftDuet's [model project organisation](https://github.com/SwiftDuet/CreateAppAssistant/blob/main/Documentation/ModelProjectOrganization.md).
