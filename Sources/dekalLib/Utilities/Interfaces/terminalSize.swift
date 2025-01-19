// Ce code détermine la taille du terminal en fonction du système d'exploitation 

import Foundation

#if os(Windows)
import WinSDK

func getTerminalSize() -> (columns: Int, rows: Int)? {
    var csbi = CONSOLE_SCREEN_BUFFER_INFO()
    let hStdout = GetStdHandle(STD_OUTPUT_HANDLE)
    if GetConsoleScreenBufferInfo(hStdout, &csbi) {
        let columns = Int(csbi.srWindow.Right - csbi.srWindow.Left + 1)
        let rows = Int(csbi.srWindow.Bottom - csbi.srWindow.Top + 1)
        return (columns, rows)
    } else {
        return nil
    }
}
#elseif os(Linux)
import Glibc

struct winsize: Codable {
    var ws_row: UInt16 = 0
    var ws_col: UInt16 = 0
    var ws_xpixel: UInt16 = 0
    var ws_ypixel: UInt16 = 0
}

func getTerminalSize() -> (columns: Int, rows: Int)? {
    var w = winsize()
    if ioctl(STDOUT_FILENO, UInt(TIOCGWINSZ), &w) == 0 {
        return (columns: Int(w.ws_col), rows: Int(w.ws_row))
    } else {
        return nil
    }
}

#else
import Darwin

struct winsize: Codable {
    var ws_row: UInt16 = 0
    var ws_col: UInt16 = 0
    var ws_xpixel: UInt16 = 0
    var ws_ypixel: UInt16 = 0
}

func getTerminalSize() -> (columns: Int, rows: Int)? {
    var w = winsize()
    if ioctl(STDOUT_FILENO, UInt(TIOCGWINSZ), &w) == 0 {
        return (columns: Int(w.ws_col), rows: Int(w.ws_row))
    } else {
        return nil
    }
}
#endif
