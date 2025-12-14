using Toybox.BluetoothLowEnergy as Ble;
using Toybox.System;
using Toybox.Lang;

class DJIOsmoBleDelegate extends Ble.BleDelegate {

    private var _controller;

    function initialize(controller) {
        BleDelegate.initialize();
        _controller = controller;
    }

    function onScanResults(scanResults) {
        System.println("Found " + scanResults.size() + " device(s)");

        for (var i = 0; i < scanResults.size(); i++) {
            var result = scanResults[i];
            var deviceName = result.getDeviceName();

            System.println("Device: " + deviceName);

            // Look for DJI Osmo devices
            // DJI devices typically have "Osmo" or "DJI" in their name
            if (deviceName != null &&
                (deviceName.find("Osmo") != null || deviceName.find("DJI") != null)) {

                System.println("Found DJI Osmo device: " + deviceName);

                try {
                    // Pair with the device
                    Ble.pairDevice(result);
                    return;
                } catch (e) {
                    System.println("Failed to pair: " + e.getErrorMessage());
                }
            }
        }
    }

    function onConnectedStateChanged(device, state) {
        System.println("Connection state changed: " + state);

        if (state == Ble.CONNECTION_STATE_CONNECTED) {
            // Get the device's services and characteristics
            var serviceUuid = Ble.stringToUuid(_controller.DJI_SERVICE_UUID);

            try {
                var service = device.getService(serviceUuid);
                if (service != null) {
                    var characteristics = service.getCharacteristics();
                    _controller.onDeviceConnected(device, characteristics);
                } else {
                    System.println("DJI service not found");
                }
            } catch (e) {
                System.println("Error getting service: " + e.getErrorMessage());
            }

        } else if (state == Ble.CONNECTION_STATE_DISCONNECTED) {
            _controller.onDeviceDisconnected();
        }
    }

    function onCharacteristicChanged(characteristic, value) {
        // Handle notifications from the DJI device
        System.println("Characteristic changed");
    }

    function onCharacteristicWrite(characteristic, status) {
        if (status == Ble.STATUS_SUCCESS) {
            System.println("Write successful");
        } else {
            System.println("Write failed: " + status);
        }
    }

    function onDescriptorWrite(descriptor, status) {
        System.println("Descriptor write: " + status);
    }

}
