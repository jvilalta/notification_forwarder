# Notification Forwarder

An Android application built with Flutter that allows you to forward notifications from selected apps to HTTP endpoints. This app provides a simple interface to manage which applications' notifications should be forwarded and their forwarding status.

## Features

- 📱 **App Selection**: Browse and select from all installed applications on your device
- 🔄 **Notification Forwarding**: Forward notifications from selected apps to HTTP endpoints
- ⚙️ **Per-App Configuration**: Enable or disable forwarding for individual applications
- 💾 **Persistent Settings**: Your forwarding preferences are saved and restored between app sessions
- 🔍 **Search Functionality**: Quickly find apps using the built-in search feature
- 📋 **App Information**: View app names and package identifiers

## Screenshots

_Screenshots coming soon..._

## Installation

### Prerequisites

- Android device running Android 5.0 (API level 21) or higher
- Flutter SDK (if building from source)
- Dart SDK 3.9.2 or higher

### Building from Source

1. Clone the repository:
   ```bash
   git clone https://github.com/yourusername/notification_forwarder.git
   cd notification_forwarder
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Build and install the APK:
   ```bash
   flutter build apk
   flutter install
   ```

## Usage

### Setting Up Notification Forwarding

1. **Launch the App**: Open the Notification Forwarder app on your device

2. **Add Applications**: 
   - Tap the "Create" button at the bottom of the main screen
   - Browse through the list of installed applications
   - Use the search bar to quickly find specific apps
   - Tap on an app to add it to your forwarding list

3. **Configure Forwarding**:
   - Toggle the switch next to each app to enable/disable notification forwarding
   - Your settings are automatically saved

4. **Grant Permissions**: 
   - The app will request notification access permissions
   - Grant these permissions to enable notification forwarding functionality

### Managing Forward Rules

- **Enable/Disable**: Use the toggle switches to control which apps are actively forwarding notifications
- **Remove Apps**: (Feature coming soon)
- **Configure Endpoints**: (Feature coming soon)

## Permissions

The app requires the following permissions:

- **Notification Access**: To read notifications from other applications
- **Internet**: To forward notifications to HTTP endpoints
- **Device Storage**: To save your forwarding preferences

## Configuration

### HTTP Endpoint Setup

_Configuration options for HTTP endpoints are currently in development._

The app will support:
- Custom HTTP endpoint URLs
- Authentication headers
- Request formatting options
- Retry mechanisms

## Dependencies

This project uses the following key dependencies:

- `flutter`: The Flutter framework
- `device_apps: ^2.2.0`: For listing installed applications
- `shared_preferences: ^2.2.2`: For persistent storage of user settings

## Architecture

The app follows a simple Flutter architecture:

- **MainScreen**: Displays the list of configured forwarding services
- **NotificationAppSelector**: Provides the interface for selecting applications
- **_ForwardingService**: Data model for storing app forwarding configuration

## Contributing

Contributions are welcome! Please feel free to submit issues, feature requests, or pull requests.

### Development Setup

1. Fork the repository
2. Create a feature branch: `git checkout -b feature/your-feature-name`
3. Make your changes and test thoroughly
4. Commit your changes: `git commit -m 'Add some feature'`
5. Push to the branch: `git push origin feature/your-feature-name`
6. Submit a pull request

## Roadmap

- [ ] HTTP endpoint configuration UI
- [ ] Custom notification formatting
- [ ] Notification filtering options
- [ ] Export/import configuration
- [ ] Background service for reliable forwarding
- [ ] Notification history and logs
- [ ] Multiple endpoint support per app

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Privacy

This app processes notifications from other applications on your device. All data processing happens locally on your device, and notifications are only forwarded to endpoints you explicitly configure.

## Support

If you encounter any issues or have questions:

- Open an issue on GitHub
- Check the existing issues for similar problems
- Provide detailed information about your device and the issue

## Acknowledgments

- Flutter team for the excellent framework
- Contributors to the `device_apps` and `shared_preferences` packages
