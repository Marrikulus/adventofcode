package main

import "core:fmt"
import "core:os"
import "core:strings"
import "core:slice"
import "core:strconv"

test_input :: ```
rgbrgbrgbr
?rv
o??v???y
??bg?v??
??b?????
???
```


main :: proc() {
    fmt.println("Result: ", puzzle(test_input));
    //data, err := os.read_entire_file("input.txt", context.allocator);
    //if err != nil {
    //    fmt.println("File read error: ", err);
    //    return
    //}
    //defer delete(data, context.allocator)
    //input := string(data)
    //fmt.println("Result: ", puzzle(&input));
}


puzzle:: proc(input: string) -> int {
    cp := strings.clone(input)
    result := 0
    for line in strings.split_iterator(&cp, "\n") {
        line_len := len(line)
        q := strings.count(line, "?")
        if line_len == q {
            result += 1
            continue
        }
        else if q > 0 {
            // TODO: question mark handling
            // try characters in the string.
        }


        fmt.println(line)
        //for c, x in line {
        //}
    }

    return result;
}


