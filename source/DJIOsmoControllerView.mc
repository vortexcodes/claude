using Toybox.WatchUi;
using Toybox.Graphics;
using Toybox.System;

class DJIOsmoControllerView extends WatchUi.View {

    private var _djiController;
    private var _statusText;
    private var _recordingStatus;

    function initialize() {
        View.initialize();
        _djiController = new DJIOsmoController();
        _statusText = WatchUi.loadResource(Rez.Strings.Disconnected);
        _recordingStatus = false;
    }

    // Load your resources here
    function onLayout(dc) {
        setLayout(Rez.Layouts.MainLayout(dc));
    }

    // Called when this View is brought to the foreground. Restore
    // the state of this View and prepare it to be shown. This includes
    // loading resources into memory.
    function onShow() {
        // Start searching for DJI Osmo devices
        _djiController.connect();
    }

    // Update the view
    function onUpdate(dc) {
        // Clear the screen
        dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_BLACK);
        dc.clear();

        var width = dc.getWidth();
        var height = dc.getHeight();

        // Draw app title
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        dc.drawText(width / 2, height / 4, Graphics.FONT_MEDIUM, "DJI Osmo", Graphics.TEXT_JUSTIFY_CENTER);

        // Draw connection status
        var connectionStatus = _djiController.getConnectionStatus();
        dc.setColor(connectionStatus ? Graphics.COLOR_GREEN : Graphics.COLOR_RED, Graphics.COLOR_TRANSPARENT);
        dc.drawText(width / 2, height / 2 - 20, Graphics.FONT_SMALL,
                    connectionStatus ? WatchUi.loadResource(Rez.Strings.Connected) : WatchUi.loadResource(Rez.Strings.Disconnected),
                    Graphics.TEXT_JUSTIFY_CENTER);

        // Draw recording status
        if (_recordingStatus) {
            dc.setColor(Graphics.COLOR_RED, Graphics.COLOR_TRANSPARENT);
            dc.drawText(width / 2, height / 2 + 20, Graphics.FONT_SMALL,
                        WatchUi.loadResource(Rez.Strings.Recording),
                        Graphics.TEXT_JUSTIFY_CENTER);
        }

        // Draw instructions
        dc.setColor(Graphics.COLOR_LT_GRAY, Graphics.COLOR_TRANSPARENT);
        dc.drawText(width / 2, height * 3 / 4, Graphics.FONT_TINY,
                    "SELECT to " + (_recordingStatus ? "stop" : "start"),
                    Graphics.TEXT_JUSTIFY_CENTER);
    }

    // Called when this View is removed from the screen. Save the
    // state of this View here. This includes freeing resources from
    // memory.
    function onHide() {
        _djiController.disconnect();
    }

    function getDJIController() {
        return _djiController;
    }

    function setRecordingStatus(status) {
        _recordingStatus = status;
        WatchUi.requestUpdate();
    }

    function getRecordingStatus() {
        return _recordingStatus;
    }

}
