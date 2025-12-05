; Mouse control with arrow keys using CapsLock toggle
; Constant speed movement matching mouse sensitivity
; Press CapsLock to enable/disable mouse control mode

#Persistent
#NoEnv
SetCapsLockState, AlwaysOff
SetBatchLines, -1
SetWinDelay, -1

; Movement speed - adjust this to match your mouse speed
global moveSpeed := 18  ; pixels per update (try 10-20 to match your preference)

; Track key states
global upPressed := false
global downPressed := false
global leftPressed := false
global rightPressed := false

; High-frequency timer for smooth movement
SetTimer, MoveMouse, 1

return

; Arrow key handlers - only active when CapsLock is ON
#If GetKeyState("CapsLock", "T")

*Up::
    upPressed := true
    return

*Up Up::
    upPressed := false
    return

*Down::
    downPressed := true
    return

*Down Up::
    downPressed := false
    return

*Left::
    leftPressed := true
    return

*Left Up::
    leftPressed := false
    return

*Right::
    rightPressed := true
    return

*Right Up::
    rightPressed := false
    return

; Left click - using vkFF (undefined key between Right Shift and Up arrow on JIS)
vkFF::
    Click
    return

; Alternative: use SC073 (the key left of Up arrow on JIS keyboard)
SC073::
    Click
    return

; Right Shift as Right Click
RShift::
    Click, Right
    return

#If

; Smooth constant-speed movement
MoveMouse:
    if (!GetKeyState("CapsLock", "T"))
        return
    
    dx := 0
    dy := 0
    
    ; Calculate movement direction
    if (upPressed)
        dy -= moveSpeed
    if (downPressed)
        dy += moveSpeed
    if (leftPressed)
        dx -= moveSpeed
    if (rightPressed)
        dx += moveSpeed
    
    ; Move mouse with DllCall for smoothness
    if (dx != 0 || dy != 0) {
        DllCall("mouse_event", "UInt", 0x0001, "Int", dx, "Int", dy, "UInt", 0, "UPtr", 0)
    }
    
    return

; CapsLock toggle with indicator
CapsLock::
    SetCapsLockState, % !GetKeyState("CapsLock", "T")
    if (GetKeyState("CapsLock", "T"))
        ToolTip, Mouse Control: ON
    else
        ToolTip, Mouse Control: OFF
    SetTimer, RemoveToolTip, 1000
    return

RemoveToolTip:
    ToolTip
    SetTimer, RemoveToolTip, Off
    return