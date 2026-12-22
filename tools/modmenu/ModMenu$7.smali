.class Lcom/zyb/modmenu/ModMenu$7;
.super Ljava/lang/Object;
.source "ModMenu.java"
.implements Landroid/view/View$OnFocusChangeListener;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFocusChange(Landroid/view/View;Z)V
    .locals 1

    # the overlay window is FLAG_NOT_FOCUSABLE by default (so taps fall
    # through to the game); when the EditText takes focus we lift that flag
    # and ask for the soft keyboard.
    invoke-static {p2}, Lcom/zyb/modmenu/ModMenu;->focusable(Z)V

    if-eqz p2, :cond_off

    invoke-static {p1}, Lcom/zyb/modmenu/ModMenu;->showKeyboard(Landroid/view/View;)V

    return-void

    :cond_off
    invoke-static {}, Lcom/zyb/modmenu/ModMenu;->hideKeyboard()V

    return-void
.end method
