#Requires AutoHotkey v2.0
#SingleInstance Force

;? App names
; if changing in the future, then it's easier
explorer := "explorer"
terminal := "wezterm-gui"


;? Paths
appdata_local := "C:\Users\Ahung\AppData\Local"


;* Functions

Komorebic(command) {
    Run(Format("komorebic {}", command), , "Hide")
}

;* Keybindings

;** Opening Programs

;? win+shift+z -> startkomo
#+z:: {
    Run Format("komorebic start")
	Sleep 500
    Run Format("komorebi-switcher")  
}
;? win+shift+x -> stop startkomo
#+x:: {
    Run Format("komorebic stop")
	if ProcessExist("komorebi-switcher.exe")
    ProcessClose("komorebi-switcher.exe")

}

;? win+q -> Browser
#q:: {
    Run(Format('"{}\BraveSoftware\Brave-Browser\Application\brave.exe"', EnvGet("ProgramFiles")))
}

;? win+e -> Explorer (add it in variables)
#e:: {
    Run(explorer)
}


;? win+enter -> Open Terminal (add it in variables)
#enter:: {
    Run(terminal)
}


;** Komorebi WM Specific

;~ Configuration

;? win+shift+r -> Reload komorebi configuration
#+r:: {
    Komorebic("reload-configuration")
}

;~ Application Specific

;? win+shift+q -> Close app
#+q:: {
    Komorebic("close")
}

;? win+m -> minimise (UK! UK!)
#m:: {
    Komorebic("minimize")
}

;? win+x -> Maximise (UK! UK!)
#x:: {
    Komorebic("toggle-maximize")
}

;~ Focusing Windows

;? win+left -> Focus Window: Left
#left:: {
    Komorebic("focus left")
}

;? win+right -> Focus Window: Right
#right:: {
    Komorebic("focus right")
}

;? win+up -> Focus Window: Up
#up:: {
    Komorebic("focus up")
}

;? win+down -> Focus Window: Down
#down:: {
    Komorebic("focus down")
}

;~ Moving Windows

;? win+shift+left -> Move Window: Left
#+left:: {
    Komorebic("move left")
}

;? win+shift+right -> Move Window: Right
#+right:: {
    Komorebic("move right")
}

;? win+shift+up -> Move Window: Up
#+up:: {
    Komorebic("move up")
}

;? win+shift+down -> Move Window: Down
#+down:: {
    Komorebic("move down")
}

;~ Window Manipulation

;? win+shift+space -> Toggle Floating
#+space:: {
    Komorebic("toggle-float")
}

;~ Focusing Workspaces

;? win+1 -> Focus Workspace: 1
#1:: {
    Komorebic("focus-workspace 0")
}

;? win+2 -> Focus Workspace: 2
#2:: {
    Komorebic("focus-workspace 1")
}

;? win+3 -> Focus Workspace: 3
#3:: {
    Komorebic("focus-workspace 2")
}

;! For Kando specific

;? win+[ -> Cycle Workspace Next
#[:: {
    Komorebic("cycle-workspace next")
}

;? win+] -> Cycle Workspace Previous
#]:: {
    Komorebic("cycle-workspace previous")
}

;? win+shift+[ -> Cycle Move Window Workspace Next
#+[:: {
    Komorebic("cycle-move-to-workspace next")
}

;? win+shift+] -> Cycle Move Window Workspace Next
#+]:: {
    Komorebic("cycle-move-to-workspace previous")
}

;~ Move Window To Workspaces

;? win+shift+1 -> Move *Focused* Window to Workspace: 1
#+1:: {
    Komorebic("move-to-workspace 0")
}

;? win+shift+2 -> Move *Focused* Window to Workspace: 2
#+2:: {
    Komorebic("move-to-workspace 1")
}

;? win+shift+3 -> Move *Focused* Window to Workspace: 3
#+3:: {
    Komorebic("move-to-workspace 2")
}


;~ Stackbar Specific

;? left_ctrl+win+left -> Stack left
<^#left:: {
    Komorebic("stack left")
}

;? left_ctrl+win+right -> Stack right
<^#right:: {
    Komorebic("stack right")
}

;? left_ctrl+win+up -> Stack up
<^#up:: {
    Komorebic("stack up")
}

;? left_ctrl+win+down -> Stack down
<^#down:: {
    Komorebic("stack down")
}

;? left_ctrl+win+u -> Stack down
<^#u:: {
    Komorebic("unstack")
}

;~ Still Stackbar but Cycling in the Stack

;? right_ctrl+win+[ -> go back in stack
>^#[:: {
    Komorebic("cycle-stack previous")
}

;? right_ctrl+win+] -> go forward in stack
>^#]:: {
    Komorebic("cycle-stack next")
}

;~ layout

;? win+shift+a] -> layout bsp
#+a:: {
    Komorebic("change-layout bsp")
}

;? win+shift+s] -> layout bsp
#+s:: {
    Komorebic("change-layout grid")
}

;? win+shift+d] -> layout bsp
#+d:: {
    Komorebic("change-layout horizontal-stack")
}
;? win+shift+p] ->  pause
#+p:: {
    Komorebic("toggle-pause")
}