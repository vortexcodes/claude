# DJI Osmo Controller for Garmin

A Garmin Connect IQ app that allows you to control your DJI Osmo products (Osmo Action, Osmo Mobile, Osmo Pocket) directly from your Garmin watch and start/stop recording wirelessly.

## Features

- **Bluetooth Connection**: Automatically discovers and connects to nearby DJI Osmo devices
- **Recording Control**: Start and stop recording with a single button press on your Garmin watch
- **Connection Status**: Visual feedback showing connection and recording status
- **Multiple Device Support**: Compatible with various DJI Osmo products

## Supported Garmin Devices

- Fenix 7, 6, 5 series
- Forerunner 945, 255
- Venu 2
- Vivoactive 4
- Epix 2
- Other watches with Bluetooth Low Energy support

## Supported DJI Products

- DJI Osmo Action series
- DJI Osmo Mobile series
- DJI Osmo Pocket series
- Other DJI devices with Bluetooth control capability

## Installation

### Option 1: Using Garmin Connect IQ Store (Coming Soon)
1. Open the Connect IQ Store app on your phone or visit [apps.garmin.com](https://apps.garmin.com)
2. Search for "DJI Osmo Controller"
3. Install to your compatible Garmin device

### Option 2: Building from Source

#### Prerequisites
- [Garmin Connect IQ SDK](https://developer.garmin.com/connect-iq/sdk/)
- Visual Studio Code with Connect IQ extension (recommended) or Eclipse with Connect IQ plugin

#### Build Steps
1. Clone this repository:
   ```bash
   git clone <repository-url>
   cd garmin-dji-osmo-controller
   ```

2. Open the project in Visual Studio Code or Eclipse

3. Configure your device:
   - In VS Code: Select your device from the Connect IQ device selector
   - In Eclipse: Right-click project > Properties > Connect IQ > Select target device

4. Build the project:
   - VS Code: Press `Ctrl+Shift+B` or use the Command Palette (`Ctrl+Shift+P`) > "Connect IQ: Build for Device"
   - Eclipse: Project > Build Project

5. Run on simulator or deploy to device:
   - VS Code: Use "Connect IQ: Run" or "Connect IQ: Build and Run"
   - Eclipse: Run > Run As > Connect IQ App

## Usage

### First Time Setup
1. Make sure your DJI Osmo device has Bluetooth enabled
2. Turn on your DJI Osmo device
3. Launch the "DJI Osmo Controller" app on your Garmin watch
4. The app will automatically search for nearby DJI Osmo devices
5. Wait for the connection status to show "Connected" (green)

### Recording Control
- **START button/SELECT button**: Press to start recording
- **BACK button**: Exit the app
- **START button/SELECT button** (while recording): Press to stop recording

### Connection Indicators
- **Green "Connected"**: Successfully connected to DJI Osmo
- **Red "Disconnected"**: Not connected to any device
- **Red "Recording..."**: Currently recording

## Troubleshooting

### Connection Issues
- **Device not found**:
  - Ensure your DJI Osmo device is powered on and in range (within 10 meters)
  - Check that Bluetooth is enabled on the DJI device
  - Try turning off and on both devices

- **Connection drops**:
  - Keep devices within close range
  - Avoid areas with heavy Bluetooth interference
  - Ensure both devices have sufficient battery

### Recording Issues
- **Recording doesn't start**:
  - Verify the connection status shows "Connected"
  - Make sure the DJI Osmo has sufficient storage space
  - Check that the DJI device is not in a mode that prevents recording

### BLE Compatibility
- Some DJI Osmo models may use different Bluetooth protocols or UUIDs
- If your specific model doesn't work, you may need to update the UUIDs in `source/DJIOsmoController.mc`

## Technical Details

### Bluetooth Communication
The app uses Bluetooth Low Energy (BLE) to communicate with DJI Osmo devices. The following service and characteristic UUIDs are used:

- **Service UUID**: `0000fff0-0000-1000-8000-00805f9b34fb`
- **Recording Characteristic UUID**: `0000fff1-0000-1000-8000-00805f9b34fb`

**Note**: Different DJI Osmo models may use different UUIDs. If you have a specific model that doesn't work, you can modify these UUIDs in the `DJIOsmoController.mc` file.

### Recording Commands
- Start Recording: `[0x01, 0x01]`
- Stop Recording: `[0x01, 0x00]`

## Advanced Configuration

### Customizing Device Detection
By default, the app looks for devices with "Osmo" or "DJI" in their Bluetooth name. To customize this:

1. Open `source/DJIOsmoBleDelegate.mc`
2. Locate the `onScanResults` function
3. Modify the device name matching logic around line 23

### Updating UUIDs for Different Models
If your DJI Osmo model uses different Bluetooth UUIDs:

1. Use a BLE scanner app (like nRF Connect) to discover your device's UUIDs
2. Open `source/DJIOsmoController.mc`
3. Update the `DJI_SERVICE_UUID` and `DJI_RECORDING_CHAR_UUID` constants

## Development

### Project Structure
```
.
├── manifest.xml                      # App configuration and permissions
├── resources/
│   ├── strings/
│   │   └── strings.xml              # String resources
│   └── layouts/
│       └── layout.xml               # UI layout
└── source/
    ├── DJIOsmoControllerApp.mc      # Main application class
    ├── DJIOsmoControllerView.mc     # View/UI handling
    ├── DJIOsmoControllerDelegate.mc # Input handling
    ├── DJIOsmoController.mc         # BLE controller
    └── DJIOsmoBleDelegate.mc        # BLE event handling
```

### Adding New Features
The app is designed to be extensible. Some ideas for enhancement:
- Photo capture support
- Camera settings control (ISO, shutter speed, etc.)
- Battery level display
- Multiple device pairing
- Recording timer
- Video mode selection

## Known Limitations

- Only one DJI device can be connected at a time
- Some DJI Osmo models may require firmware updates for Bluetooth compatibility
- BLE range is limited to approximately 10 meters in open space
- Recording status feedback depends on DJI device capabilities

## Contributing

Contributions are welcome! Please feel free to submit issues or pull requests.

## License

This project is provided as-is for personal use. Please ensure compliance with both Garmin and DJI's terms of service when using this application.

## Disclaimer

This is an unofficial third-party application and is not affiliated with, endorsed by, or supported by DJI or Garmin. Use at your own risk. The developer assumes no responsibility for any damage or data loss that may occur from using this application.

## Support

For issues, questions, or feature requests, please open an issue on the GitHub repository.

## Version History

### v1.0.0 (Initial Release)
- Bluetooth connection to DJI Osmo devices
- Start/stop recording control
- Connection status display
- Support for multiple Garmin watch models
