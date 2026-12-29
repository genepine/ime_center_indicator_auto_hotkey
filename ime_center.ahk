#Requires AutoHotkey v2.0
#SingleInstance Force

box := Gui("+AlwaysOnTop -Caption +ToolWindow +E0x20")
box.BackColor := "222222"
box.SetFont("s48 cWhite", "Meiryo UI")
label := box.Add("Text", "w140 h110 Center 0x200")
WinSetTransparent(210, box)

SetTimer(Check, 100)

Query(ime, command) {
    value := 0
    ok := DllCall("SendMessageTimeoutW", "Ptr", ime, "UInt", 0x283, "Ptr", command,
        "Ptr", 0, "UInt", 2, "UInt", 50, "Ptr*", &value)
    return ok ? value : -1
}

Check() {
    static last := ""
    try {
        hwnd := WinExist("A")
        if focus := ControlGetFocus("A")
            hwnd := focus
        ime := DllCall("imm32\ImmGetDefaultIMEWnd", "Ptr", hwnd, "Ptr")
    } catch {
        return
    }
    if !ime
        return
    open := Query(ime, 5)   ; IMEのオン/オフ
    mode := Query(ime, 1)   ; 入力モード
    if (open < 0 || mode < 0)
        return

    if (!open)
        state := "A"
    else if !(mode & 1)
        state := (mode & 8) ? "Ａ" : "A"
    else if (mode & 2)
        state := (mode & 8) ? "カ" : "ｶ"
    else
        state := "あ"

    if (state != last) {
        if (last != "") {
            label.Value := state
            box.Show("NoActivate Center AutoSize")
            SetTimer(HideBox, -700)   ; 表示時間(ミリ秒)
        }
        last := state
    }
}

HideBox() => box.Hide()
