# Test Instructions for Bluetooth Light Controller

## Quick Test Checklist

### Pre-Test Setup:
- [ ] Arduino is powered and connected to HC-05/HC-06
- [ ] Relay module is connected to Arduino Pin 7
- [ ] AC lamp is connected through relay (optional for testing)
- [ ] Android phone has Bluetooth enabled
- [ ] Flutter app is installed and running

### Test Steps:

#### 1. Basic App Functionality Test
1. **Launch App**: Open the Light Controller app
2. **Permission Check**: Grant all requested permissions
3. **UI Verification**: 
   - App should show "Disconnected" status
   - Scan button should be available
   - Light control button should be disabled (grayed out)

#### 2. Bluetooth Device Discovery Test
1. **Tap Scan**: Press the "Scan" button
2. **Wait**: Allow 10 seconds for device discovery
3. **Check Results**: 
   - Should see available Bluetooth devices
   - HC-05/HC-06 should appear in the list
   - Device name and address should be displayed

#### 3. Connection Test
1. **Select Device**: Tap on your HC-05/HC-06 device
2. **Tap Connect**: Press the "Connect" button
3. **Wait for Connection**: 
   - Status should change to "Connecting..."
   - Then to "Connected to [Device Name]"
   - Light control button should become enabled

#### 4. Light Control Test
1. **Toggle Light**: Press the large toggle button
2. **Check Response**:
   - Button should change color (Red ↔ Green)
   - Button text should change ("TURN LIGHT ON" ↔ "TURN LIGHT OFF")
   - Light bulb icon should change (outline ↔ filled)
   - Success dialog should appear

#### 5. Arduino Response Test
1. **Check Arduino LED**: Built-in LED (Pin 13) should toggle with light state
2. **Check Serial Monitor**: Open Arduino IDE Serial Monitor
3. **Verify Commands**: Should see incoming commands and responses

#### 6. Disconnection Test
1. **Tap Disconnect**: Press the "Disconnect" button
2. **Verify State**: 
   - Status should return to "Disconnected"
   - Light control button should be disabled
   - Device list should be available again

## Expected Behaviors

### Successful Operation:
- ✅ App finds Bluetooth devices
- ✅ Connection establishes successfully
- ✅ Light toggle works reliably
- ✅ Status updates correctly
- ✅ Error messages are clear and helpful

### Error Handling:
- ✅ App handles Bluetooth disabled gracefully
- ✅ Connection failures show appropriate messages
- ✅ Invalid commands are rejected
- ✅ App doesn't crash on errors

## Troubleshooting Quick Reference

### If App Can't Find Devices:
1. Check Bluetooth is enabled on phone
2. Ensure location services are enabled
3. Grant all permissions
4. Restart the app

### If Connection Fails:
1. Verify HC-05/HC-06 is powered
2. Check wiring connections
3. Ensure Arduino sketch is uploaded
4. Try manual pairing in phone settings

### If Light Doesn't Toggle:
1. Check relay connections
2. Verify Arduino Pin 7 is connected
3. Test with Serial Monitor
4. Check AC wiring (if using real lamp)

### If App Crashes:
1. Restart the app
2. Check Flutter dependencies
3. Verify Android version compatibility
4. Clear app data and reinstall

## Performance Expectations

### Response Times:
- Device scan: < 10 seconds
- Connection: < 5 seconds
- Light toggle: < 1 second
- UI updates: Immediate

### Reliability:
- Connection should remain stable
- Commands should be acknowledged
- App should handle disconnections gracefully
- No memory leaks or crashes

## Safety Reminders

### During Testing:
- Keep fire extinguisher nearby
- Don't leave system unattended
- Test with low-power LED first
- Verify all connections before powering

### Electrical Safety:
- Ensure proper grounding
- Use appropriate wire gauges
- Check relay ratings
- Follow local electrical codes

## Success Criteria

The system is working correctly when:
1. ✅ App can discover and connect to HC-05/HC-06
2. ✅ Light toggle commands are sent successfully
3. ✅ Arduino responds correctly to commands
4. ✅ UI updates reflect actual system state
5. ✅ Error handling works as expected
6. ✅ No crashes or freezes occur
7. ✅ Connection remains stable during use

## Next Steps After Testing

Once basic functionality is confirmed:
1. **Hardware Integration**: Connect real AC lamp
2. **Safety Testing**: Test emergency shutdown
3. **Stress Testing**: Rapid command sequences
4. **Long-term Testing**: Extended operation periods
5. **Feature Enhancement**: Add scheduling, multiple relays, etc.

---

**Note**: Always prioritize safety when working with electrical components. If you're unsure about any aspect, consult a qualified electrician.
