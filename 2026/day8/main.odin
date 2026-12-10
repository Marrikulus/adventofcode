package main

import "core:fmt"
import "core:os"
import "core:math"
import "core:strings"
import "core:slice"
import "core:strconv"


main :: proc() {
    puzzle("abcde", 60, 8);
    puzzle("mjncshkq", 1405, 16);
}

puzzle :: proc(seed: string, pass_start, pass_length: int) {
    pass_end := pass_start + pass_length;

    builder : strings.Builder;
    strings.builder_init(&builder);
    defer strings.builder_destroy(&builder);

    strings.write_string(&builder, seed);
    step := 1;
    lower := 0;
    upper := lower + step;

    for strings.builder_len(builder) < pass_end {
        lower = step - 1;
        upper = lower + step;

        //fmt.println("lower: ", lower, " upper: ", upper);
        for i := upper; i > lower; i -= 1 {
            //fmt.println("access: [", i-1,":", i, "]");
            strings.write_string(&builder, strings.to_string(builder)[i-1:i]);
        }
        step += 1;
    }

    fmt.println("len: ", strings.builder_len(builder));
    result := strings.to_string(builder)
    //fmt.println("whole: ", result);
    fmt.println("Result: ", result[pass_start-1: pass_end-1]);
}

