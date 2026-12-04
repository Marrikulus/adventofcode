import std::io;
import std::collections::list;
import std::collections::map;

def Vec2 = usz[2];

def VecList = List(<Vec2>);
def AxisMap = HashMap(<usz, VecList>);

struct Guard
{
    Vec2 pos;
    Vec2 dir;
}

fn void! main()
{

    String test =
`....#.....
.........#
..........
..#.......
.......#..
..........
.#..^.....
........#.
#.........
......#...`;

    io::printfn("test: %d", solve(test));
    //String file = (String)io::file::load_temp("../inputs/day6.txt")!;
    //io::printfn("input: %d", solve(file));

    //io::printfn("test: %d", solve2(test));
    //String file = (String)io::file::load_temp("../inputs/day6.txt")!;
    //io::printfn("input: %d", solve2(file));
}


fn int solve(String input)
{
    AxisMap xmap;
    xmap.new_init();
    defer xmap.free();
    //AxisMap ymap;
    //ymap.new_init();
    

    // maybe 2 maps instead for each axis?
    //VecList list = map.get_ref(x) ?? ;
    // xmap.set(num, count+1);
    VecList blocks;
    blocks.new_init();
    Splitter lines = file.trim("\n").splitter("\n");
    Guard g;
    usz y = 0;
    while(try String s = lines.next()) {
        y += 1;
        if(s.len == 0) continue;

        usz x = 0;
        while(x < line.len)
        {
            if(line[x] == '#') {
                blocks.push({x, y});
            }
            else if(line[x] == '^') {
                g = {{x, y}, {0,1}};
            }
            x += 1;
        }
    }


    VecList currentX;
    currentX.new_init();
    VecList currentY;
    currentX.new_init();

    foreach(Vec2 block : blocks) {
        if( g.pos.x == block.x) {
            currentX.push(block);
        }
        else if( g.pos.y == block.y) {
            currentY.push(block);
        }
    }

    
    

    int sum = 0;

    return sum;
}

fn int solve2(String input)
{
    int sum = 0;

    return sum;
}
