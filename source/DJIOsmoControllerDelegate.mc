using Toybox.WatchUi;
using Toybox.System;

class DJIOsmoControllerDelegate extends WatchUi.BehaviorDelegate {

    function initialize() {
        BehaviorDelegate.initialize();
    }

    function onSelect() {
        var view = WatchUi.getCurrentView()[0];
        var djiController = view.getDJIController();
        var isRecording = view.getRecordingStatus();

        if (!djiController.getConnectionStatus()) {
            // Try to reconnect if not connected
            djiController.connect();
            return true;
        }

        if (isRecording) {
            // Stop recording
            djiController.stopRecording();
            view.setRecordingStatus(false);
        } else {
            // Start recording
            djiController.startRecording();
            view.setRecordingStatus(true);
        }

        return true;
    }

    function onBack() {
        // Exit the app
        System.exit();
        return true;
    }

}
