package main

import "core:fmt"
import "core:os"
import "core:strings"
import "core:slice"
import "core:strconv"

test_input := [?]int {
57,
57,
55,
57,
76,
78,
57,
45,
43,
78,
43,
76,
43,
78,
57,
45,
57,
76,
43,
43,
76
}

Entry :: struct {
    key: int,
    value: int,
}

main :: proc() {
    //puzzle(test_input[:]);
    data, err := os.read_entire_file("input.txt", context.allocator);
    if err != nil {
        fmt.println("File read error: ", err);
        return
    }
    defer delete(data, context.allocator)

    input := make([dynamic]int)
    defer delete(input)
    it := string(data);
    for line in strings.split_lines_iterator(&it) {
        n, ok := strconv.parse_int(line)
        if ok {
            append(&input, n)
        }
        else {
            fmt.println("Failed to parse int: '", line, "'");
        }
    }

    puzzle(input[:]);
}


puzzle:: proc(input: []int) {
    counts := make(map[int]int)
    defer delete(counts)
    for num in input {
        if num in counts {
            counts[num] += 1;
        }
        else {
            counts[num] = 1;
        }
    }

    entries := make([dynamic]Entry)
    defer delete(entries)

    for key, value in counts {
        append(&entries, Entry{key, value});
        fmt.println("key: ", key," Value: ", value);
    }

    slice.sort_by(entries[:], proc(a,b: Entry) -> bool {
        return a.value < b.value
    })

    result := 0;
    for entry, index in entries {
        if index == 3 {
            break
        }
        if index == 0 {
            result = entry.key
        }
        else {
            result *= entry.key
        }
        fmt.println(entry);
    }

    fmt.println("Result: ", result);
}

