#Requires AutoHotkey v2.0

; =========================
; 1) Keep Left Win ↔ Left Ctrl swap
; =========================
*LWin::Send "{LCtrl down}"
*LWin up::Send "{LCtrl up}"

*LCtrl::Send "{LWin down}"
*LCtrl up::Send "{LWin up}"

; =========================
; 2) MOD4 sources
;    - RWin (tap disabled; change if you want Start on tap)
;    - vkC0 = your ` (grave accent) key — tap still types `
; =========================
RWin::Return
vkC0::Send "{vkC0}"   ; preserve grave accent on tap

; Helper to send nav with Shift-aware selection
sendNav(key) {
    if GetKeyState("Shift", "P")
        Send "+{" key "}"
    else
        Send "{" key "}"
}

; =========================
; 3) MOD4 number layer (unchanged by Shift)
; =========================
vkC0 & u::Send "7"
RWin & u::Send "7"

vkC0 & i::Send "8"
RWin & i::Send "8"

vkC0 & o::Send "9"
RWin & o::Send "9"

vkC0 & j::Send "4"
RWin & j::Send "4"

vkC0 & k::Send "5"
RWin & k::Send "5"

vkC0 & l::Send "6"
RWin & l::Send "6"

vkC0 & m::Send "1"
RWin & m::Send "1"

vkC0 & ,::Send "2"
RWin & ,::Send "2"

vkC0 & .::Send "3"
RWin & .::Send "3"

vkC0 & Space::Send "0"
RWin & Space::Send "0"

; =========================
; 4) MOD4 navigation/editing with Shift support
; =========================
vkC0 & a::sendNav("Home")
RWin  & a::sendNav("Home")

vkC0 & g::sendNav("End")
RWin  & g::sendNav("End")

vkC0 & s::sendNav("Left")
RWin  & s::sendNav("Left")

vkC0 & d::sendNav("Down")
RWin  & d::sendNav("Down")

vkC0 & f::sendNav("Right")   ; fixed: Right, not Left
RWin  & f::sendNav("Right")

vkC0 & e::sendNav("Up")
RWin  & e::sendNav("Up")

; Editing (don’t Shift-modify these)
vkC0 & w::Send "{Backspace}"
RWin  & w::Send "{Backspace}"

vkC0 & r::Send "{Delete}"
RWin  & r::Send "{Delete}"

; =========================
; 5) CapsLock dual-role: tap = Esc, hold = Ctrl  (v2-safe)
; =========================
SetCapsLockState "AlwaysOff"  ; prevent true Caps toggling

*CapsLock::
{
    ; Start acting as Ctrl immediately so combos see it
    Send "{Ctrl down}"

    ; Wait up to 150 ms for release
    timedOut := KeyWait("CapsLock", "T0.15")

    if !timedOut {
        ; quick tap -> Esc
        Send "{Ctrl up}"
        Send "{Esc}"
        return
    }

    ; Otherwise it's a hold; keep Ctrl until release
    KeyWait "CapsLock"   ; wait for key-up (no timeout)
    Send "{Ctrl up}"
}

; --- Make the key left of "1" behave like US ` / ~ ---
; On many ISO boards this key is VK_OEM_5 (vkDC). If it’s different for you,
; replace vkDC with whatever you see in AHK’s Key history.

vkE2::
{
    if GetKeyState("Shift", "P") {
        SendText("~")          ; literal tilde
    } else {
        SendText("``")         ; ONE backtick — doubled to escape in a string
        ; alternatively: SendText(Chr(96))  ; also sends a single `
    }
}

; --- left MOD4 + arrow keys = media controls ---

vkC0 & Left::Send "{Media_Prev}"
vkC0 & Right::Send "{Media_Next}"
vkC0 & Down::Send "{Media_Play_Pause}"