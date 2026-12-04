import std::io;
import std::collections::list;

def NumList = List(<int>);

fn void! main()
{
    String test =
`7 6 4 2 1
1 2 7 8 9
9 7 6 2 1
1 3 2 4 5
8 6 4 4 1
1 3 6 7 9`;

    //io::printfn("test: %d", solve2(test));

    String file = (String)io::file::load_temp("../inputs/day2.txt")!;
    io::printfn("input: %d", solve2(file));
}

fn int solve(String input)
{
    NumList list;
    list.new_init();
    int sum = 0;
    Splitter lines = input.trim("\n").splitter("\n");
    while(try String line = lines.next()) {
        if(line.len == 0) continue;
        //io::printfn("%s", line);
        String[] nums = line.split(" ");
        foreach(String n : nums) {
            int! res = n.to_int();
            if(catch excuse = res) {
                io::printn(excuse);
                break;
            }
            list.push(res);
        }
        bool safe = isSafe(list);
        list.clear();

        if(safe) {
            sum += 1;
        }
    }

    return sum;
}

fn int solve2(String input)
{
    NumList list;
    NumList list2;
    list.new_init();
    int sum = 0;
    Splitter lines = input.trim("\n").splitter("\n");
    while(try String line = lines.next()) {
        if(line.len == 0) continue;
        String[] nums = line.split(" ");
        foreach(String n : nums) {
            int! res = n.to_int();
            if(catch excuse = res) {
                io::printn(excuse);
                break;
            }
            list.push(res);
        }

        bool safe = isSafe(list);
        if(!safe) {
            for(usz skip = 0; skip < list.len(); skip++)
            {
                list2.clear();
                foreach(index, num : list)
                {
                    if(skip != index) list2.push(num);
                }

                if(isSafe(list2))
                {
                    safe = true;
                    break;
                }
            }

        }

        list.clear();

        if(safe) {
            sum += 1;
        }
    }

    return sum;
}
fn bool isSafe(NumList list)
{
    bool safe = true;
    bool pos = (list[0] - list[1]) > 0;
    for(usz i = 1; i < list.len() && safe;i++)
    {
        int diff = list[i-1] - list[i];
        //io::printf("%d ", diff);
        if (pos) {
            safe = 3 >= diff && diff > 0;
        }
        else {
            safe = 0 > diff && diff >= -3;
        }
        //io::printn("");
    }

    return safe;
}
