package org.hndteam.deltarune;
public class RunnerKeyboardController {
    public static final boolean DEBUG_SHOW_HIDDEN_TEXT_FIELD = False;
    public static final int KEYBOARD_EVENT_SOURCE_DEFAULT = 4355;
    public static final String KEYBOARD_STATUS_HIDDEN = "hidden";
    public static final String KEYBOARD_STATUS_HIDING = "hiding";
    public static final String KEYBOARD_STATUS_SHOWING = "showing";
    public static final String KEYBOARD_STATUS_VISIBLE = "visible";
    private static int ms_estimatedKeyboardHeight;
    private android.view.View m_activityView;
    private android.content.Context m_context;
    private int m_currentAutocapitalizationType;
    private int m_currentKeyboardHeight;
    private int m_currentKeyboardType;
    private boolean m_currentPredictiveTextEnabled;
    private int m_currentReturnKeyType;
    private android.widget.EditText m_editText;
    private android.view.inputmethod.InputMethodManager m_inputMethodManager;
    private String m_keyboardStatus;
    private boolean m_physicalKeyboardConnected;
    private boolean m_setTextHandlerEnabled;
    private android.graphics.Rect m_viewActiveRect;
    private android.os.Handler m_viewHandler;
    private boolean m_virtualKeyboardActive;
    private boolean m_virtualKeyboardStatusRequested;
    private org.hndteam.deltarune.RunnerKeyboardController$KeyboardResultReceiver m_virtualKeyboardToggleResultReceiver;
    private org.hndteam.deltarune.RunnerKeyboardController$KeyboardResultReceiver m_virtualKeyboardVisibilityCheckAdjustReceiver;
    private org.hndteam.deltarune.RunnerKeyboardController$KeyboardResultReceiver m_virtualKeyboardVisibilityCheckResultReceiver;
    private boolean m_virtualKeyboardVisible;

    static RunnerKeyboardController()
    {
        int v0_1;
        if (android.os.Build$VERSION.SDK_INT < 21) {
            v0_1 = 0;
        } else {
            v0_1 = 48;
        }
        org.hndteam.deltarune.RunnerKeyboardController.ms_estimatedKeyboardHeight = (v0_1 + 100);
        return;
    }

    RunnerKeyboardController(android.content.Context p3, android.view.inputmethod.InputMethodManager p4, android.view.View p5, android.os.Handler p6)
    {
        this.m_context = 0;
        this.m_inputMethodManager = 0;
        this.m_activityView = 0;
        this.m_viewHandler = 0;
        this.m_keyboardStatus = "hidden";
        this.m_virtualKeyboardActive = 0;
        this.m_virtualKeyboardVisible = 0;
        this.m_virtualKeyboardStatusRequested = 0;
        this.m_physicalKeyboardConnected = 0;
        this.m_virtualKeyboardToggleResultReceiver = 0;
        this.m_virtualKeyboardVisibilityCheckAdjustReceiver = 0;
        this.m_virtualKeyboardVisibilityCheckResultReceiver = 0;
        this.m_editText = 0;
        this.m_viewActiveRect = new android.graphics.Rect();
        this.m_currentKeyboardType = 0;
        this.m_currentReturnKeyType = 0;
        this.m_currentAutocapitalizationType = 0;
        this.m_currentKeyboardHeight = 0;
        this.m_currentPredictiveTextEnabled = 0;
        this.m_setTextHandlerEnabled = 0;
        this.m_context = p3;
        this.m_inputMethodManager = p4;
        this.m_activityView = p5;
        this.m_viewHandler = p6;
        return;
    }

    public static org.hndteam.deltarune.RunnerKeyboardController Create(android.content.Context p2, android.view.View p3, android.os.Handler p4)
    {
        android.view.inputmethod.InputMethodManager v0_2 = ((android.view.inputmethod.InputMethodManager) p2.getSystemService("input_method"));
        if (v0_2 != null) {
            return new org.hndteam.deltarune.RunnerKeyboardController(p2, v0_2, p3, p4).Init();
        } else {
            return 0;
        }
    }

    private static int[] GetStringCodepoints(String p6)
    {
        int v0 = p6.length();
        int v1 = 0;
        int[] v2_0 = 0;
        int v3_2 = 0;
        while (v2_0 < v0) {
            v3_2++;
            v2_0 += Character.charCount(p6.codePointAt(v2_0));
        }
        int[] v2_1 = new int[v3_2];
        int v3_1 = 0;
        while (v1 < v0) {
            int v4_0 = p6.codePointAt(v1);
            int v5 = (v3_1 + 1);
            v2_1[v3_1] = v4_0;
            v1 += Character.charCount(v4_0);
            v3_1 = v5;
        }
        return v2_1;
    }

    private void Init()
    {
        this.InitTextField();
        this.InitReceivers();
        return;
    }

    private void InitReceivers()
    {
        this.m_virtualKeyboardToggleResultReceiver = new org.hndteam.deltarune.RunnerKeyboardController$2(this, this);
        this.m_virtualKeyboardVisibilityCheckAdjustReceiver = new org.hndteam.deltarune.RunnerKeyboardController$3(this, this);
        this.m_virtualKeyboardVisibilityCheckResultReceiver = new org.hndteam.deltarune.RunnerKeyboardController$4(this, this);
        this.m_activityView.getViewTreeObserver().addOnGlobalLayoutListener(new org.hndteam.deltarune.RunnerKeyboardController$KeyboardLayoutListener(this, this));
        return;
    }

    private void InitTextField()
    {
        this.m_viewHandler.post(new org.hndteam.deltarune.RunnerKeyboardController$1(this, this));
        return;
    }

    static synthetic android.widget.EditText access$000(org.hndteam.deltarune.RunnerKeyboardController p0)
    {
        return p0.m_editText;
    }

    static synthetic android.widget.EditText access$002(org.hndteam.deltarune.RunnerKeyboardController p0, android.widget.EditText p1)
    {
        p0.m_editText = p1;
        return p1;
    }

    static synthetic android.content.Context access$100(org.hndteam.deltarune.RunnerKeyboardController p0)
    {
        return p0.m_context;
    }

    static synthetic android.view.inputmethod.InputMethodManager access$1000(org.hndteam.deltarune.RunnerKeyboardController p0)
    {
        return p0.m_inputMethodManager;
    }

    static synthetic org.hndteam.deltarune.RunnerKeyboardController$KeyboardResultReceiver access$1100(org.hndteam.deltarune.RunnerKeyboardController p0)
    {
        return p0.m_virtualKeyboardVisibilityCheckAdjustReceiver;
    }

    static synthetic boolean access$200(org.hndteam.deltarune.RunnerKeyboardController p0)
    {
        return p0.m_setTextHandlerEnabled;
    }

    static synthetic int[] access$300(String p0)
    {
        return org.hndteam.deltarune.RunnerKeyboardController.GetStringCodepoints(p0);
    }

    static synthetic android.view.View access$400(org.hndteam.deltarune.RunnerKeyboardController p0)
    {
        return p0.m_activityView;
    }

    static synthetic int access$502(org.hndteam.deltarune.RunnerKeyboardController p0, int p1)
    {
        p0.m_currentKeyboardType = p1;
        return p1;
    }

    static synthetic int access$602(org.hndteam.deltarune.RunnerKeyboardController p0, int p1)
    {
        p0.m_currentReturnKeyType = p1;
        return p1;
    }

    static synthetic int access$702(org.hndteam.deltarune.RunnerKeyboardController p0, int p1)
    {
        p0.m_currentAutocapitalizationType = p1;
        return p1;
    }

    static synthetic boolean access$802(org.hndteam.deltarune.RunnerKeyboardController p0, boolean p1)
    {
        p0.m_currentPredictiveTextEnabled = p1;
        return p1;
    }

    static synthetic org.hndteam.deltarune.RunnerKeyboardController$KeyboardResultReceiver access$900(org.hndteam.deltarune.RunnerKeyboardController p0)
    {
        return p0.m_virtualKeyboardToggleResultReceiver;
    }

    public String GetInputString()
    {
        String v0_0 = this.m_editText;
        if (v0_0 == null) {
            return "";
        } else {
            return v0_0.getText().toString();
        }
    }

    public boolean GetPhysicalKeyboardConnected()
    {
        return this.m_physicalKeyboardConnected;
    }

    public boolean GetPredictiveTextEnabled()
    {
        return this.m_currentPredictiveTextEnabled;
    }

    public boolean GetVirtualKeyboardActive()
    {
        return this.m_virtualKeyboardActive;
    }

    public int GetVirtualKeyboardHeightCached()
    {
        return this.m_currentKeyboardHeight;
    }

    public boolean GetVirtualKeyboardVisible()
    {
        return this.m_virtualKeyboardVisible;
    }

    public void OnActivityLayoutChanged()
    {
        int v3 = 1;
        if (this.VirtualKeyboardGetHeight() < ((int) android.util.TypedValue.applyDimension(1, ((float) org.hndteam.deltarune.RunnerKeyboardController.ms_estimatedKeyboardHeight), this.m_activityView.getResources().getDisplayMetrics()))) {
            v3 = 0;
        }
        if (v3 != this.m_virtualKeyboardVisible) {
            this.SetVirtualKeyboardVisible(v3);
            if (v3 == 0) {
                this.m_keyboardStatus = "hidden";
            } else {
                this.m_keyboardStatus = "visible";
            }
            this.VirtualKeyboardReportStatus();
            return;
        } else {
            return;
        }
    }

    public void OnPhysicalKeyboardKeyEvent(int p1, android.view.KeyEvent p2)
    {
        return;
    }

    public void OnVirtualKeyboardVisibilityCheckResult(int p3)
    {
        if (p3 == 0) {
            this.SetVirtualKeyboardActive(1);
            this.m_keyboardStatus = "visible";
        } else {
            if ((p3 == 1) || ((p3 == 2) || (p3 == 3))) {
                this.SetVirtualKeyboardActive(0);
                this.m_keyboardStatus = "hidden";
            }
        }
        this.m_viewHandler.post(new org.hndteam.deltarune.RunnerKeyboardController$6(this, p3));
        return;
    }

    public void SetInputString(int[] p4, boolean p5)
    {
        if (this.m_editText != null) {
            int v0_2 = 0;
            if (p5) {
                this.m_setTextHandlerEnabled = 0;
            }
            String v1_4 = new StringBuilder();
            while (v0_2 < p4.length) {
                v1_4.appendCodePoint(p4[v0_2]);
                v0_2++;
            }
            int v0_1 = v1_4.toString();
            String v1_1 = new StringBuilder("[VK] SetInputString. Length: ");
            v1_1.append(p4.length);
            v1_1.append(". New string: ");
            v1_1.append(v0_1);
            android.util.Log.i("yoyo", v1_1.toString());
            this.m_editText.setText(v0_1);
            this.m_editText.setSelection(v0_1.length());
            if (p5) {
                this.m_setTextHandlerEnabled = 1;
            }
            return;
        } else {
            return;
        }
    }

    public void SetPhysicalKeyboardConnected(boolean p1)
    {
        this.m_physicalKeyboardConnected = p1;
        return;
    }

    public void SetVirtualKeyboardActive(boolean p1)
    {
        this.m_virtualKeyboardActive = p1;
        return;
    }

    public void SetVirtualKeyboardVisible(boolean p1)
    {
        this.m_virtualKeyboardVisible = p1;
        return;
    }

    public void UpdateKeyboardStatusFromIMMResult(int p2)
    {
        if (p2 == null) {
            this.m_keyboardStatus = "visible";
        } else {
            if (p2 == 1) {
                this.m_keyboardStatus = "hidden";
            } else {
                if (p2 == 2) {
                    this.m_keyboardStatus = "showing";
                } else {
                    if (p2 == 3) {
                        this.m_keyboardStatus = "hiding";
                    }
                }
            }
        }
        return;
    }

    public int VirtualKeyboardGetHeight()
    {
        this.m_activityView.getWindowVisibleDisplayFrame(this.m_viewActiveRect);
        return (this.m_activityView.getHeight() - (this.m_viewActiveRect.bottom - this.m_viewActiveRect.top));
    }

    public boolean VirtualKeyboardGetStatus()
    {
        return this.m_virtualKeyboardActive;
    }

    public void VirtualKeyboardHide()
    {
        this.VirtualKeyboardToggle(0, 0, 0, 0, 1, org.hndteam.deltarune.RunnerKeyboardController.GetStringCodepoints(this.GetInputString()));
        return;
    }

    public void VirtualKeyboardReportStatus()
    {
        this.m_virtualKeyboardStatusRequested = 0;
        int v0_1 = this.VirtualKeyboardGetHeight();
        this.m_currentKeyboardHeight = v0_1;
        com.yoyogames.runner.RunnerJNILib.OnVirtualKeyboardStatus(this.m_keyboardStatus, v0_1);
        return;
    }

    public void VirtualKeyboardToggle(boolean p12, int p13, int p14, int p15, boolean p16, int[] p17)
    {
        android.os.Handler v9 = this.m_viewHandler;
        org.hndteam.deltarune.RunnerKeyboardController$5 v10 = new org.hndteam.deltarune.RunnerKeyboardController$5;
        v10(this, p12, p13, p15, p16, p14, p17);
        v9.post(v10);
        return;
    }
}
