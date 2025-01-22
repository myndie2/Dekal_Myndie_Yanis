// affiche le titre du jeu.
public func title() -> Void {
    let terminal = getTerminalSize()
    var space = " "
    if let ts : (columns:Int,rows:Int) = terminal {
        space = String(repeating: " ", count: ts.columns / 2 - 20)
    }
    print()
    print(space + " ______   _______  ___   _  _______  ___ ")   
    print(space + "|      | |       ||   | | ||   _   ||   |") 
    print(space + "|  _    ||    ___||   |_| ||  |_|  ||   |  ") 
    print(space + "| | |   ||   |___ |      _||       ||   |  ") 
    print(space + "| |_|   ||    ___||     |_ |       ||   |__")
    print(space + "|       ||   |___ |    _  ||   _   ||       |")
    print(space + "|______| |_______||___| |_||__| |__||_______|")
    print(String(repeating: "\n", count: 10))
}