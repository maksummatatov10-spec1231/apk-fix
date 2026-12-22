package org.hndteam.deltarune;
 class GamepadHandler_API12 extends org.hndteam.deltarune.GamepadHandler {
    private java.util.ArrayList m_Gamepads;

    public GamepadHandler_API12()
    {
        this.m_Gamepads = new java.util.ArrayList();
        return;
    }

    public int GetButtonMask(android.view.InputDevice p1)
    {
        return 0;
    }

    public org.hndteam.deltarune.GamepadHandler_API12$GamepadInstance GetGamepad(int p4)
    {
        int v0 = 0;
        while (v0 < this.m_Gamepads.size()) {
            org.hndteam.deltarune.GamepadHandler_API12$GamepadInstance v1_1 = ((org.hndteam.deltarune.GamepadHandler_API12$GamepadInstance) this.m_Gamepads.get(v0));
            if (v1_1.idDevice != p4) {
                v0++;
            } else {
                return v1_1;
            }
        }
        return 0;
    }

    public String GetJoystickDescriptor(android.view.InputDevice p1)
    {
        return p1.getName();
    }

    public int GetProductId(android.view.InputDevice p1)
    {
        return 0;
    }

    public int GetVendorId(android.view.InputDevice p1)
    {
        return 0;
    }

    public boolean HandleKeyEvent(int p3, android.view.KeyEvent p4)
    {
        int v1;
        int v3_1 = this.GetGamepad(p3);
        if (v3_1 == 0) {
            v1 = 0;
        } else {
            int v0 = p4.getAction();
            v1 = 1;
            if (v0 != 0) {
                if (v0 != 1) {
                } else {
                    com.yoyogames.runner.RunnerJNILib.onGPKeyUp(v3_1.idDevice, p4.getKeyCode());
                }
            } else {
                com.yoyogames.runner.RunnerJNILib.onGPKeyDown(v3_1.idDevice, p4.getKeyCode());
            }
        }
        return v1;
    }

    public boolean HandleMotionEvent(android.view.MotionEvent p8)
    {
        if ((p8.getSource() & 16777232) != 0) {
            int v0_2 = p8.getActionIndex();
            if (p8.getActionMasked() == 2) {
                org.hndteam.deltarune.GamepadHandler_API12$GamepadInstance v1_1 = this.GetGamepad(p8.getDeviceId());
                if (v1_1 != null) {
                    int v2_0 = 0;
                    float v3_0 = 0;
                    while (v3_0 < v1_1.axes.size()) {
                        float v4_11 = ((android.view.InputDevice$MotionRange) v1_1.axes.get(v3_0));
                        com.yoyogames.runner.RunnerJNILib.onGPNativeAxis(v1_1.idDevice, v3_0, ((((p8.getAxisValue(v4_11.getAxis(), v0_2) - v4_11.getMin()) / v4_11.getRange()) * 1073741824) - 1065353216));
                        v3_0++;
                    }
                    while (v2_0 < v1_1.hats.size()) {
                        com.yoyogames.runner.RunnerJNILib.onGPNativeHat(v1_1.idDevice, (v2_0 / 2), ((float) Math.round(p8.getAxisValue(((android.view.InputDevice$MotionRange) v1_1.hats.get(v2_0)).getAxis(), v0_2))), ((float) Math.round(p8.getAxisValue(((android.view.InputDevice$MotionRange) v1_1.hats.get((v2_0 + 1))).getAxis(), v0_2))));
                        v2_0 += 2;
                    }
                }
            }
        }
        return 1;
    }

    public void PollInputDevices()
    {
        String v0_0 = this;
        int v1_0 = android.view.InputDevice.getDeviceIds();
        int v3_1 = 0;
        while (v3_1 < v1_0.length) {
            java.util.ArrayList v4_1 = v1_0[v3_1];
            if ((v4_1 >= null) && (v0_0.GetGamepad(v4_1) == null)) {
                StringBuilder v13_1 = android.view.InputDevice.getDevice(v4_1);
                java.util.ArrayList v14_0 = v13_1.getSources();
                if (((v14_0 & 16) == 16) || (((v14_0 & 1025) == 1025) || ((v14_0 & 513) == 513))) {
                    org.hndteam.deltarune.GamepadHandler_API12$GamepadInstance v2_4 = new org.hndteam.deltarune.GamepadHandler_API12$GamepadInstance();
                    java.util.ArrayList v14_2 = v13_1.getMotionRanges();
                    java.util.Collections.sort(v14_2, new org.hndteam.deltarune.GamepadHandler_API12$RangeComparator());
                    v2_4.idDevice = v4_1;
                    v2_4.name = v13_1.getName();
                    v2_4.desc = v0_0.GetJoystickDescriptor(v13_1);
                    v2_4.axes = new java.util.ArrayList();
                    v2_4.hats = new java.util.ArrayList();
                    v2_4.vendorId = v0_0.GetVendorId(v13_1);
                    v2_4.productId = v0_0.GetProductId(v13_1);
                    v2_4.buttonMask = v0_0.GetButtonMask(v13_1);
                    java.util.ArrayList v4_11 = v14_2.iterator();
                    while (v4_11.hasNext()) {
                        StringBuilder v13_5 = ((android.view.InputDevice$MotionRange) v4_11.next());
                        if ((v13_5.getSource() & 16) != 0) {
                            if ((v13_5.getAxis() != 15) && (v13_5.getAxis() != 16)) {
                                v2_4.axes.add(v13_5);
                            } else {
                                v2_4.hats.add(v13_5);
                            }
                        }
                    }
                    v0_0.m_Gamepads.add(v2_4);
                    com.yoyogames.runner.RunnerJNILib.onGPDeviceAdded(v2_4.idDevice, v2_4.name, v2_4.desc, v2_4.productId, v2_4.vendorId, v2_4.axes.size(), (v2_4.hats.size() / 2), v2_4.buttonMask);
                    String v0_5 = new StringBuilder("GAMEPAD :: found device id:");
                    v0_5.append(v1_0[v3_1]);
                    v0_5.append(" name:");
                    v0_5.append(v2_4.name);
                    v0_5.append(" desc:");
                    v0_5.append(v2_4.desc);
                    v0_5.append(" productId:");
                    v0_5.append(v2_4.productId);
                    v0_5.append(" vendorId:");
                    v0_5.append(v2_4.vendorId);
                    v0_5.append(" maskButtons:");
                    v0_5.append(Integer.toHexString(v2_4.buttonMask));
                    v0_5.append(" numHats:");
                    v0_5.append((v2_4.hats.size() / 2));
                    v0_5.append(" numAxes:");
                    v0_5.append(v2_4.axes.size());
                    android.util.Log.i("yoyo", v0_5.toString());
                }
            }
            v3_1++;
            v0_0 = this;
        }
        String v0_2 = new java.util.ArrayList();
        java.util.ArrayList v4_0 = 0;
        while (v4_0 < this.m_Gamepads.size()) {
            String v12_10 = ((org.hndteam.deltarune.GamepadHandler_API12$GamepadInstance) this.m_Gamepads.get(v4_0));
            StringBuilder v13_6 = 0;
            while ((v13_6 < v1_0.length) && (v12_10.idDevice != v1_0[v13_6])) {
                v13_6++;
            }
            if (v13_6 == v1_0.length) {
                v0_2.add(Integer.valueOf(v12_10.idDevice));
                StringBuilder v13_10 = new StringBuilder("GAMEPAD :: removed device id:");
                v13_10.append(v12_10.idDevice);
                v13_10.append(" name:");
                v13_10.append(v12_10.name);
                v13_10.append(" desc:");
                v13_10.append(v12_10.desc);
                v13_10.append(" productId:");
                v13_10.append(v12_10.productId);
                v13_10.append(" vendorId:");
                v13_10.append(v12_10.vendorId);
                v13_10.append(" maskButtons:");
                v13_10.append(Integer.toHexString(v12_10.buttonMask));
                v13_10.append(" numHats:");
                v13_10.append((v12_10.hats.size() / 2));
                v13_10.append(" numAxes:");
                v13_10.append(v12_10.axes.size());
                android.util.Log.i("yoyo", v13_10.toString());
            }
            v4_0++;
        }
        int v1_1 = 0;
        while (v1_1 < v0_2.size()) {
            java.util.ArrayList v4_28 = ((Integer) v0_2.get(v1_1)).intValue();
            com.yoyogames.runner.RunnerJNILib.onGPDeviceRemoved(v4_28);
            int v5_0 = 0;
            while (v5_0 < this.m_Gamepads.size()) {
                if (((org.hndteam.deltarune.GamepadHandler_API12$GamepadInstance) this.m_Gamepads.get(v5_0)).idDevice != v4_28) {
                    v5_0++;
                } else {
                    this.m_Gamepads.remove(v5_0);
                    break;
                }
            }
            v1_1++;
        }
        android.util.Log.i("yoyo", "GAMEPAD: Enumeration complete");
        return;
    }
}
