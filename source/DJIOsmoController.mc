using Toybox.BluetoothLowEnergy as Ble;
using Toybox.System;
using Toybox.Lang;

class DJIOsmoController {

    private var _bleDelegate;
    private var _device;
    private var _connected;
    private var _recordingCharacteristic;

    // DJI Osmo BLE service and characteristic UUIDs
    // Note: These are example UUIDs - actual DJI UUIDs may vary by model
    const DJI_SERVICE_UUID = "0000fff0-0000-1000-8000-00805f9b34fb";
    const DJI_RECORDING_CHAR_UUID = "0000fff1-0000-1000-8000-00805f9b34fb";

    // Recording commands
    const CMD_START_RECORDING = [0x01, 0x01];
    const CMD_STOP_RECORDING = [0x01, 0x00];

    function initialize() {
        _connected = false;
        _device = null;
        _recordingCharacteristic = null;

        try {
            _bleDelegate = new DJIOsmoBleDelegate(self);
            Ble.setDelegate(_bleDelegate);
        } catch (e) {
            System.println("BLE initialization failed: " + e.getErrorMessage());
        }
    }

    function connect() {
        if (_connected) {
            return;
        }

        try {
            // Start scanning for DJI Osmo devices
            var scanOptions = {
                :serviceUuids => [Ble.stringToUuid(DJI_SERVICE_UUID)]
            };

            Ble.setScanState(Ble.SCAN_STATE_SCANNING);
            System.println("Scanning for DJI Osmo devices...");
        } catch (e) {
            System.println("Failed to start BLE scan: " + e.getErrorMessage());
        }
    }

    function disconnect() {
        if (_device != null) {
            try {
                Ble.unpairDevice(_device);
            } catch (e) {
                System.println("Disconnect error: " + e.getErrorMessage());
            }
            _device = null;
            _connected = false;
            _recordingCharacteristic = null;
        }

        try {
            Ble.setScanState(Ble.SCAN_STATE_OFF);
        } catch (e) {
        }
    }

    function onDeviceConnected(device, characteristics) {
        _device = device;
        _connected = true;
        Ble.setScanState(Ble.SCAN_STATE_OFF);

        System.println("DJI Osmo connected!");

        // Find the recording control characteristic
        for (var i = 0; i < characteristics.size(); i++) {
            var char = characteristics[i];
            var uuid = char.getUuid().toString();

            if (uuid.equals(DJI_RECORDING_CHAR_UUID)) {
                _recordingCharacteristic = char;
                System.println("Found recording characteristic");
                break;
            }
        }
    }

    function onDeviceDisconnected() {
        _connected = false;
        _device = null;
        _recordingCharacteristic = null;
        System.println("DJI Osmo disconnected");
    }

    function getConnectionStatus() {
        return _connected;
    }

    function startRecording() {
        if (!_connected || _recordingCharacteristic == null) {
            System.println("Cannot start recording - not connected");
            return false;
        }

        try {
            _recordingCharacteristic.requestWrite(CMD_START_RECORDING, {
                :writeType => Ble.WRITE_TYPE_DEFAULT
            });
            System.println("Start recording command sent");
            return true;
        } catch (e) {
            System.println("Failed to start recording: " + e.getErrorMessage());
            return false;
        }
    }

    function stopRecording() {
        if (!_connected || _recordingCharacteristic == null) {
            System.println("Cannot stop recording - not connected");
            return false;
        }

        try {
            _recordingCharacteristic.requestWrite(CMD_STOP_RECORDING, {
                :writeType => Ble.WRITE_TYPE_DEFAULT
            });
            System.println("Stop recording command sent");
            return true;
        } catch (e) {
            System.println("Failed to stop recording: " + e.getErrorMessage());
            return false;
        }
    }

}
