![Shakuro PoliteCoreData](title_image.png)
<br><br>
# PoliteCoreData
![Version](https://img.shields.io/badge/version-1.10.0-blue.svg)
![Platform](https://img.shields.io/badge/platform-iOS-lightgrey.svg)
![License MIT](https://img.shields.io/badge/license-MIT-green.svg)

- [Requirements](#requirements)
- [Installation](#installation)
- [Usage](#usage)
- [License](#license)

A Swift Core Data wrapper. PoliteCoreData uses Swift models instead Core Data managed objects because their usage is not safe. Also PoliteCoreData supports incremental migration that solves problem migrating between not neighboring versions (e.g version 1 to version 5).

## Requirements

- iOS 15.0+
- Xcode 15.0+
- Swift 5.0+

## Installation

### Swift Package Manager

To integrate PoliteCoreData into your Xcode project with Swift Package Manager, add it as a dependency in Xcode (File → Add Package Dependencies…) using the repository URL, or add it to your `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/shakurocom/PoliteCoreData.git", from: "1.10.0")
]
```

Then add the `PoliteCoreData` product to your target and `import PoliteCoreData`.

### CocoaPods (legacy)

CocoaPods is deprecated and no longer receives updates; the last version published there is 1.9.1. It is kept for existing projects — use Swift Package Manager for new integrations.

To integrate PoliteCoreData into your Xcode project with CocoaPods, specify it in your `Podfile`:

```ruby
pod 'Shakuro.PoliteCoreData'
```

Then, run the following command:

```bash
$ pod install
```

### Manually

If you prefer not to use a dependency manager, you can integrate Shakuro.PoliteCoreData simply by copying it to your project.

## Usage

Have a look at the [PoliteCoreData_Example](https://github.com/shakurocom/PoliteCoreData/tree/master/PoliteCoreData_Example)

## License

Shakuro.PoliteCoreData is released under the MIT license. [See LICENSE](https://github.com/shakurocom/PoliteCoreData/blob/master/LICENSE.md) for details.

## Give it a try and reach us

Explore our expertise in <a href="https://shakuro.com/services/native-mobile-development/?utm_source=github&utm_medium=repository&utm_campaign=polite-core-data">Native Mobile Development</a> and <a href="https://shakuro.com/services/ios-dev/?utm_source=github&utm_medium=repository&utm_campaign=polite-core-data">iOS Development</a>.</p>

If you need professional assistance with your mobile or web project, feel free to <a href="https://shakuro.com/get-in-touch/?utm_source=github&utm_medium=repository&utm_campaign=polite-core-data">contact our team</a>

