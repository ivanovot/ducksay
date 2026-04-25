package main

import (
    "fmt"
    "os"
    "strings"
)

func main() {
    if len(os.Args) < 2 {
        fmt.Println("Использование: ducksay <текст>")
        return
    }

    text := strings.Join(os.Args[1:], " ")
    printDuck(text)
}

func printDuck(text string) {
    length := len([]rune(text))

    // верх рамки
    fmt.Println(" " + strings.Repeat("-", length+2))
    fmt.Println("< " + text + " >")
    fmt.Println(" " + strings.Repeat("-", length+2))

	duck := `   \
    \		
     \   -------
        /       \
       > q       |
        \       /_------/|
        /    ______      /
        \   (      \    /
        _-_-_-_-_-_-_-_-_
`
	
    // утка
    fmt.Println(duck)
}
