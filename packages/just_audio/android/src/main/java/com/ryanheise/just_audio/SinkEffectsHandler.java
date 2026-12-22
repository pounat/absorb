package com.ryanheise.just_audio;

import io.flutter.plugin.common.BinaryMessenger;
import io.flutter.plugin.common.MethodCall;
import io.flutter.plugin.common.MethodChannel;
import io.flutter.plugin.common.MethodChannel.Result;
import java.util.HashMap;
import java.util.Map;

/**
 * Absorb patch: answers the equalizer channel until MainActivity takes it
 * over. An engine started by Android Auto or a headset button has no activity,
 * so the saved loudness, bass and bands never reached the player, and opening
 * the app mid-book did not send them again.
 */
final class SinkEffectsHandler implements MethodChannel.MethodCallHandler {
    static void register(BinaryMessenger messenger) {
        new MethodChannel(messenger, "com.absorb.equalizer")
                .setMethodCallHandler(new SinkEffectsHandler());
    }

    @Override
    public void onMethodCall(MethodCall call, Result result) {
        switch (call.method) {
            case "init":
                Map<String, Object> info = new HashMap<>();
                info.put("frequencies", EqController.BAND_HZ);
                info.put("minLevel", -15.0);
                info.put("maxLevel", 15.0);
                result.success(info);
                return;
            case "setEnabled":
                EqController.setEnabled(Boolean.TRUE.equals(call.argument("enabled")));
                break;
            case "setBand":
                EqController.setBandMb(intArg(call, "band"), intArg(call, "level"));
                break;
            case "setBassBoost":
                EqController.setBassStrength(intArg(call, "strength"));
                break;
            case "setLoudness":
                GainController.setGainMb(intArg(call, "gain"));
                break;
            case "setMono":
                MonoController.setMonoEnabled(Boolean.TRUE.equals(call.argument("enabled")));
                break;
            // The virtualizer needs the activity, but an error here would stop
            // the values sent after it.
            case "attachSession":
            case "setVirtualizer":
                break;
            default:
                result.notImplemented();
                return;
        }
        result.success(true);
    }

    private static int intArg(MethodCall call, String name) {
        Integer value = call.argument(name);
        return value == null ? 0 : value;
    }
}
