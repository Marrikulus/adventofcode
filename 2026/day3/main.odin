package main

import "core:fmt"
import "core:os"
import "core:strings"
import "core:slice"
import "core:strconv"

test_input1 :: ```
#..#
.##.
.##.
#..#
```
test_input2 :: ```
#...#
.....
..#.#
.....
#.#.#
```
test_input3 :: ```
#.#.#
.....
#.#.#
.....
#.#.#
```
test_input4 :: ```
#####
#####
#####
#####
#####
```


main :: proc() {
    //cp1 := strings.clone(test_input1)
    //puzzle(&cp1);
    //cp2 := strings.clone(test_input2)
    //puzzle(&cp2);
    //cp3 := strings.clone(test_input3)
    //puzzle(&cp3);
    //cp4 := strings.clone(test_input4)
    //puzzle(&cp4);
    data, err := os.read_entire_file("input.txt", context.allocator);
    if err != nil {
        fmt.println("File read error: ", err);
        return
    }
    defer delete(data, context.allocator)
    input := string(data)
    fmt.println("Result: ", puzzle(&input));
}


puzzle:: proc(input: ^string) -> int {
    height := strings.count(input^, "\n") + 1
    width := strings.index_rune(input^, '\n')
    arr := make([]rune, height * width)

    //fmt.println(width, height);
    y := 0
    for line in strings.split_iterator(input, "\n") {
        for c, x in line {
            index := y * width + x;
            arr[index] = c;
        }
        y += 1
    }

    result := 0
    for y in 0..<height {
        for x in 0..<width {
            index := y * width + x;
            dist_to_eol := width-x-1
            dist_to_bottom := height-y-1
            m := min(dist_to_eol, dist_to_bottom)
            if arr[index] == '#' && m > 0 {
                //fmt.println(x,y,width, width-x-1);
                for i in 1..=m {
                    tx := y * width + (x+i)
                    ty := (y+i) * width + (x+0)
                    tz := (y+i) * width + (x+i)
                    if arr[tx] == '#' && arr[ty] == '#' && arr[tz] == '#' {
                        result += 1
                    }
                }
            }
        }
    }
    //fmt.println(result);
    return result;
}


