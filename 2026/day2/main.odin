package main

import "core:fmt"
import "core:os"
import "core:strings"
import "core:slice"
import "core:strconv"

pattern := "roygbv";
pattern2 := "rvbgyo";

test_input := "roygbv";

main :: proc() {
    //fmt.println("Test: ","rybryb", " result: ", rearrange("rybryb"));
    //puzzle("rrrrrr");
    //puzzle("oooooo");
    //puzzle("yyyyyy");
    //puzzle("gggggg");
    //puzzle("bbbbbb");
    //puzzle("vvvvvv");
    //puzzle("roygbv");
    //puzzle("vbgyor");
    //puzzle("vvvvvv");
    puzzle(rearrange("rybryb"));
    puzzle(rearrange("vrvbvg"));
    puzzle(rearrange("groovyyoyo"));
    puzzle(rearrange("roygbvroygbvroygbv"));
    data, err := os.read_entire_file("input.txt", context.allocator);
    if err != nil {
        fmt.println("File read error: ", err);
        return
    }
    defer delete(data, context.allocator)
    fmt.println("Result: ", puzzle(rearrange(string(data))));
}

rearrange :: proc(input: string) -> string {
    data := make([]u8, len(input))
    copy(data, transmute([]u8)(input))
    slice.sort_by_with_data(data, proc(a,b: u8, user_data: rawptr) -> bool {
        pat := cast(^string)user_data
        a_index := strings.index_byte(pat^, a)
        b_index := strings.index_byte(pat^, b)
        return a_index < b_index
    }, &pattern2)
    result := string(data)
    return result
}

puzzle:: proc(input: string) -> int {
    result := 0;
    current_codepoint := 'r';
    for codepoint in input {
        cur  := strings.index_rune(pattern, current_codepoint)
        next := strings.index_rune(pattern, codepoint)
        if next < 0 {
            continue
        }
        dist := next - cur;
        if (dist < 1) {
            dist += 6
        }
        result += dist
        current_codepoint = codepoint
    }
    fmt.println(input, " ", result)
    return result
}


