package main

import "core:fmt"
import "core:os"
import "core:math"
import "core:strings"
import "core:slice"
import "core:strconv"

//test_input :: `[9] [*9] [/2] [1->9] [oct] [bksp]`

OpType :: enum {
    Num,
    Mul,
    Div,
    Replace,
    Oct,
    Bksp,
}
Op :: struct {
    type: OpType,
    num: int,
    replace_to: int
}
test_inputs := []Op{
    Op{ type = .Num, num = 9},
    Op{ type = .Mul, num = 9},
    Op{ type = .Div, num = 2},
    Op{ type = .Replace, num = 1, replace_to = 9 },
    Op{ type = .Oct},
    Op{ type = .Bksp},
}

main :: proc() {
    fmt.println("Result: ", puzzle(test_inputs));
    //data, err := os.read_entire_file("input.txt", context.allocator);
    //if err != nil {
    //    fmt.println("File read error: ", err);
    //    return
    //}
    //defer delete(data, context.allocator)
    //input := string(data)
    //fmt.println("Result: ", puzzle(&input));
}


puzzle:: proc(input: []Op) -> int {
    result := 0;

    // results: Mapop;
    nums: [dynamic]Op;
    for op in input {
        if op.type == .Num {
            result += op.num;
            append(&nums, op);
            fmt.println(op.type, ": ", op.num);
        }
    }

    for n in nums {
        num := n.num;
        for op in input {
            num = run_op(op, num);
        }
        fmt.println( num);
    }

    return result;
}

run_op :: proc(op: Op, num: int) -> int
{
    fmt.println("Op: ", op.type, op.num, " on ", num);
    switch(op.type) {
        case .Num: return (num * 10) + op.num;
        case .Mul: return num * op.num;
        case .Div: return num / op.num;
        case .Replace:
            str, _was_alloc := strings.replace(int_to_string(num), int_to_string(op.num), int_to_string(op.replace_to), -1)
            return string_to_int(str);
        case .Oct:
            n, _ok := strconv.parse_i64_of_base(int_to_string(num), 8);
            return int(n);
        case .Bksp:
            str := int_to_string(num);
            substr := str[0:len(str)-1];
            return string_to_int(substr);
    }

    panic("Undefined op type");
}

int_to_string :: proc(num: int) -> string {
    buf: [100]byte;
    count := math.count_digits_of_base(num, 10);

    str := strconv.write_int(buf[:], i64(num), 10);
    //if !ok {
    //    fmt.eprintln("Number: ", num);
    //    panic("Failed to convert number to string");
    //}

    return strings.clone(str)
}

string_to_int :: proc(str: string) -> int {
    n, ok := strconv.parse_int(str, 10)
    if !ok {
        fmt.eprintln("str: ", str);
        panic("Failed to convert string to number");
    }
    return n;
}


