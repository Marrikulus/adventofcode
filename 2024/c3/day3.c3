import std::io;
import std::collections::list;

def NumList = List(<int>);

fn void! main()
{
    //String test = `xmul(2,4)%&mul[3,7]!@^do_not_mul(5,5)+mul(32,64]then(mul(11,8)mul(8,5))`;
    //usz i = String.index_of(test[4..], "mul(")!;
    //io::printfn("test: %s", test[i..];
    //i = String.index_of(test[i..], "mul(")!;
    //io::printfn("test: %s", test[i..];
    //i = String.index_of(test[i..], "mul(")!;
    //io::printfn("test: %s", test[i..];
    //io::printfn("test: %d", solve(test));

    //String file = (String)io::file::load_temp("../inputs/day3.txt")!;
    //io::printfn("input: %d", solve(file));


    String test = `xmul(2,4)&mul[3,7]!^don't()_mul(5,5)+mul(32,64](mul(11,8)undo()?mul(8,5))`;
    io::printfn("test: %d", solve2(test));

    String file = (String)io::file::load_temp("../inputs/day3.txt")!;
    io::printfn("input: %d", solve2(file));
}

fn int solve(String input)
{
    NumList list;
    list.new_init();
    int sum = 0;
    usz i = 0;
    //io::printfn("start: %d", input.len);
    while(i < input.len)
    {
        usz! test = String.index_of(input[i..], "mul(");
        if(catch excuse = test) {
            io::printfn("catch: %s", excuse);
            break;
        }
        i += test;
        //io::printfn("test:%d %s", i, input[i..]);
        i += 4;
        usz! comma = String.index_of_char(input[i..], ',');
        if(catch excuse = comma) {
            io::printfn("Find comma failed: %s", excuse);
            break;
        }
        String before = input[i..(i+comma-1)];
        if(before.len > 4) {
            continue;
        }
        int! first = before.to_int();
        if(catch first) {
            continue;
        }
        //io::printfn("before comma:%s", before);
        i += comma+1;
        usz! close = String.index_of_char(input[i..], ')');
        if(catch excuse = close) {
            io::printfn("Find close failed: %s", excuse);
            break;
        }
        String after = input[i..(i+close-1)];
        if(after.len > 4) {
            continue;
        }
        int! second = after.to_int();
        if(catch second) {
            continue;
        }
        //io::printfn("after comma:%s", after);

        sum += first * second;
    }

    return sum;
}

fn int solve2(String input)
{
    bool add = true;
    int sum = 0;
    usz i = 0;
    while(i < input.len)
    {
        if(input[i..].starts_with("mul(")) {
            i += 4;
            //io::printfn("test:%d %s", i, input[i..]);
            usz! comma = String.index_of_char(input[i..], ',');
            if(catch excuse = comma) {
                io::printfn("Find comma failed: %s", excuse);
                break;
            }
            String before = input[i..(i+comma-1)];
            if(before.len > 4) {
                continue;
            }
            int! first = before.to_int();
            if(catch first) {
                continue;
            }
            //io::printfn("before comma:%s", before);
            i += comma+1;
            usz! close = String.index_of_char(input[i..], ')');
            if(catch excuse = close) {
                io::printfn("Find close failed: %s", excuse);
                break;
            }
            String after = input[i..(i+close-1)];
            if(after.len > 4) {
                continue;
            }
            int! second = after.to_int();
            if(catch second) {
                continue;
            }
            //io::printfn("after comma:%s", after);

            if(add) {
                sum += first * second;
            }
            
        } else if(input[i..].starts_with("do()")) {
            i += 4;
            add = true;
        } else if(input[i..].starts_with("don't()")) {
            i += 7;
            add = false;
        } else {
            i += 1;
        }
    }
    return sum;
}
