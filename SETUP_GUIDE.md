# Bluetooth Light Controller - Complete Setup Guide

## Table of Contents
1. [Hardware Requirements](#hardware-requirements)
2. [Wiring Diagram](#wiring-diagram)
3. [Arduino Setup](#arduino-setup)
4. [Flutter App Setup](#flutter-app-setup)
5. [Testing and Troubleshooting](#testing-and-troubleshooting)
6. [Safety Considerations](#safety-considerations)

## Hardware Requirements

### Required Components:
- **Arduino Board**: Uno, Nano, or ESP32
- **Bluetooth Module**: HC-05 or HC-06
- **Relay Module**: 5V Single Channel Relay Module
- **AC Lamp/Bulb**: Any standard AC light bulb
- **Power Supply**: 5V for Arduino and relay module
- **Breadboard and Jumper Wires**: For connections
- **Android Phone**: For running the Flutter app

### Optional Components:
- **LED Indicator**: For visual status feedback
- **Buzzer**: For audio feedback
- **Current Sensor**: For overcurrent protection
- **Temperature Sensor**: For thermal protection

## Wiring Diagram

### Text-Based Wiring Instructions:

```
ARDUINO BOARD:
┌─────────────────────────────────────────┐
│                                         │
│  Arduino Uno/Nano/ESP32                 │
│                                         │
│  ┌─────────┐    ┌─────────┐            │
│  │   5V    │────│   GND   │            │
│  └─────────┘    └─────────┘            │
│       │              │                 │
│       │              │                 │
│       ▼              ▼                 │
│  ┌─────────┐    ┌─────────┐            │
│  │   Pin 2 │    │   Pin 3 │            │
│  └─────────┘    └─────────┘            │
│       │              │                 │
│       │              │                 │
│       ▼              ▼                 │
│  ┌─────────┐    ┌─────────┐            │
│  │   Pin 7 │    │  Pin 13 │            │
│  └─────────┘    └─────────┘            │
└─────────────────────────────────────────┘
       │              │              │
       │              │              │
       ▼              ▼              ▼
┌─────────┐    ┌─────────┐    ┌─────────┐
│ HC-05/  │    │ RELAY   │    │ STATUS  │
│ HC-06   │    │ MODULE  │    │ LED     │
│         │    │         │    │         │
│ VCC─────┼────│ VCC     │    │         │
│ GND─────┼────│ GND     │    │         │
│ TX──────┼────│         │    │         │
│ RX──────┼────│ Signal──┼────│         │
└─────────┘    └─────────┘    └─────────┘
                       │
                       ▼
                ┌─────────────┐
                │   AC LAMP   │
                │             │
                │ Live Wire   │
                │ Through     │
                │ Relay       │
                │             │
                │ Neutral     │
                │ Direct      │
                └─────────────┘
```

### Detailed Connections:

#### HC-05/HC-06 Bluetooth Module:
- **VCC** → Arduino 5V
- **GND** → Arduino GND
- **TX** → Arduino Pin 2 (SoftwareSerial RX)
- **RX** → Arduino Pin 3 (SoftwareSerial TX)

#### Relay Module:
- **VCC** → Arduino 5V
- **GND** → Arduino GND
- **Signal** → Arduino Pin 7

#### Status LED (Optional):
- **Anode** → Arduino Pin 13 (with 220Ω resistor)
- **Cathode** → Arduino GND

#### AC Load (Lamp):
- **Live Wire** → Through relay COM and NO terminals
- **Neutral Wire** → Direct connection to power source
- **Ground** → Proper grounding as per local electrical codes

## Arduino Setup

### Step 1: Install Arduino IDE
1. Download Arduino IDE from [arduino.cc](https://www.arduino.cc/en/software)
2. Install the IDE on your computer
3. Open Arduino IDE

### Step 2: Upload the Sketch
1. Open the `arduino_light_controller.ino` file in Arduino IDE
2. Select your Arduino board from Tools → Board
3. Select the correct port from Tools → Port
4. Click Upload button (→) to upload the sketch

### Step 3: Verify Upload
1. Open Serial Monitor (Tools → Serial Monitor)
2. Set baud rate to 9600
3. You should see: "Light Controller Ready"
4. Commands: '1' = ON, '0' = OFF

### Step 4: Bluetooth Module Configuration (if needed)
1. Connect HC-05/HC-06 to Arduino as per wiring diagram
2. Upload a simple test sketch to configure Bluetooth module
3. Default settings are usually sufficient:
   - Baud Rate: 9600
   - Device Name: HC-05 or HC-06
   - PIN: 1234 or 0000

## Flutter App Setup

### Step 1: Install Dependencies
1. Open terminal in your Flutter project directory
2. Run: `flutter pub get`
3. This will install the required packages:
   - `flutter_bluetooth_serial: ^0.4.0`
   - `permission_handler: ^10.2.0`

### Step 2: Android Permissions
The app automatically requests permissions, but you can manually add them to `android/app/src/main/AndroidManifest.xml`:

```xml
<uses-permission android:name="android.permission.BLUETOOTH" />
<uses-permission android:name="android.permission.BLUETOOTH_ADMIN" />
<uses-permission android:name="android.permission.BLUETOOTH_CONNECT" />
<uses-permission android:name="android.permission.BLUETOOTH_SCAN" />
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
```

### Step 3: Build and Install
1. Connect your Android phone via USB
2. Enable USB debugging on your phone
3. Run: `flutter run`
4. The app will be installed and launched on your phone

## Testing and Troubleshooting

### Initial Testing:
1. **Power Up**: Connect Arduino to power supply
2. **Bluetooth Check**: Ensure HC-05/HC-06 LED is blinking (not connected) or solid (connected)
3. **App Launch**: Open the Flutter app on your phone
4. **Permission Grant**: Grant all requested permissions
5. **Device Scan**: Tap "Scan" to find Bluetooth devices
6. **Connection**: Select your HC-05/HC-06 device and tap "Connect"
7. **Light Control**: Use the toggle button to control the light

### Common Issues and Solutions:

#### Issue 1: App can't find Bluetooth devices
**Solution:**
- Ensure Bluetooth is enabled on your phone
- Check if location services are enabled
- Grant all permissions when prompted
- Try restarting the app

#### Issue 2: Connection fails
**Solution:**
- Verify HC-05/HC-06 is powered and LED is blinking
- Check wiring connections
- Ensure Arduino sketch is uploaded correctly
- Try pairing the device manually in phone settings first

#### Issue 3: Light doesn't turn on/off
**Solution:**
- Check relay module connections
- Verify AC wiring is correct
- Test relay with a simple LED first
- Check Serial Monitor for Arduino debugging messages

#### Issue 4: App crashes or freezes
**Solution:**
- Restart the app
- Check if all dependencies are installed correctly
- Ensure Android version is compatible (API 21+)
- Clear app data and reinstall

### Debugging Steps:
1. **Arduino Debugging**:
   - Open Serial Monitor in Arduino IDE
   - Watch for incoming commands and responses
   - Verify relay pin is toggling correctly

2. **Flutter App Debugging**:
   - Use `flutter run` with verbose output
   - Check console for error messages
   - Test with different Bluetooth devices

3. **Hardware Debugging**:
   - Use multimeter to check voltages
   - Test relay module independently
   - Verify Bluetooth module with simple serial communication

## Safety Considerations

### Electrical Safety:
1. **AC Voltage Warning**: Working with AC voltage can be dangerous
2. **Proper Grounding**: Ensure proper grounding for all AC connections
3. **Insulation**: Use proper insulation for all connections
4. **Circuit Breaker**: Install appropriate circuit breaker for protection
5. **Professional Help**: If unsure, consult a qualified electrician

### Hardware Safety:
1. **Power Ratings**: Ensure relay can handle your lamp's power rating
2. **Heat Management**: Provide adequate ventilation for components
3. **Overcurrent Protection**: Consider adding fuse or circuit breaker
4. **Emergency Shutdown**: Test emergency shutdown functionality

### Software Safety:
1. **Connection Timeout**: App includes connection timeout handling
2. **Error Handling**: Proper error messages for user feedback
3. **State Management**: Consistent state tracking between app and Arduino
4. **Validation**: Input validation for all commands

### Testing Safety:
1. **Low Power Testing**: Test with low-power LED before AC lamp
2. **Supervision**: Never leave the system unattended during testing
3. **Fire Safety**: Keep fire extinguisher nearby during testing
4. **Documentation**: Document all connections and modifications

## Additional Features

### Optional Enhancements:
1. **Multiple Relays**: Extend for multiple lights
2. **Scheduling**: Add time-based control
3. **Voice Control**: Integrate with voice assistants
4. **Web Interface**: Add web-based control
5. **Data Logging**: Log usage patterns
6. **Energy Monitoring**: Add power consumption tracking

### Advanced Safety Features:
1. **Watchdog Timer**: Automatic reset on system failure
2. **Temperature Monitoring**: Shutdown on overheating
3. **Current Monitoring**: Protection against overcurrent
4. **Backup Power**: UPS for critical applications

## Support and Maintenance

### Regular Maintenance:
1. **Connection Check**: Regularly test Bluetooth connection
2. **Wiring Inspection**: Check for loose connections
3. **Software Updates**: Keep Flutter and Arduino libraries updated
4. **Backup**: Keep backup of working configurations

### Troubleshooting Resources:
- Arduino Forum: [forum.arduino.cc](https://forum.arduino.cc)
- Flutter Documentation: [flutter.dev](https://flutter.dev)
- Bluetooth Serial Library: [pub.dev](https://pub.dev/packages/flutter_bluetooth_serial)

---

**Note**: This system involves working with AC voltage. Always prioritize safety and consider consulting a qualified electrician for AC wiring if you're not experienced with electrical work.
