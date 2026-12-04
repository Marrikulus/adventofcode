import std::io;
import std::collections::list;

def Strings = List(<String>);

fn bool short_circuit()
{

    io::printn("got run");
    return true;
}

def Ints = List(<int>);
fn void! main()
{
//    String test =
//`..X...
//.SAMX.
//.A..A.
//XMAS.S
//.X....`;

//    String test =
//`....XXMAS.
//.SAMXMS...
//...S..A...
//..A.A.MS.X
//XMASAMX.MM
//X.....XA.A
//S.S.S.S.SS
//.A.A.A.A.A
//..M.M.M.MM
//.X.X.XMASX`;
    //io::printfn("test: %d", solve(test));
    //String file = (String)io::file::load_temp("../inputs/day4.txt")!;
    //io::printfn("input: %d", solve(file));

    String test = 
`.M.S......
..A..MSMS.
.M.S.MAA..
..A.ASMSM.
.M.S.M....
..........
S.S.S.S.S.
.A.A.A.A..
M.M.M.M.M.
..........`;

    io::printfn("test: %d", solve2(test));

    String file = (String)io::file::load_temp("../inputs/day4.txt")!;
    io::printfn("input: %d", solve2(file));
}


fn int solve(String input)
{
    
    int sum = 0;
    Strings strings;
    strings.new_init();
    defer strings.free();
    io::printn('X');
    io::printn('M');
    io::printn('A');
    io::printn('S');
    io::printn();

    //rows
    Splitter lines = input.trim("\n").splitter("\n");
    while(try String line = lines.next()) {
        strings.push(line);
    }
    
    for(usz y = 0; y < strings.len(); y++) {
        String line = strings[y];
        usz x = 0;
        while(x < line.len)
        {
            //io::printn(strings[y+0][x]);
            if(line[x..].starts_with("XMAS") || line[x..].starts_with("SAMX")) {
                sum += 1;
            }
            if(y < (strings.len()-3)) {
                if(
                   (strings[y+0][x] == 'X' &&
                    strings[y+1][x] == 'M' &&
                    strings[y+2][x] == 'A' &&
                    strings[y+3][x] == 'S')  ||
                   (strings[y+0][x] == 'S' &&
                    strings[y+1][x] == 'A' &&
                    strings[y+2][x] == 'M' &&
                    strings[y+3][x] == 'X')) {
                    //io::printfn("col:(%d:%d)", y, x);
                    sum += 1;
                }
            }
            if(y < (strings.len() - 3) && x < (line.len - 3)) {
                if(
                    (strings[y+0][x+0] == 'X' &&
                     strings[y+1][x+1] == 'M' &&
                     strings[y+2][x+2] == 'A' &&
                     strings[y+3][x+3] == 'S')  ||
                    (strings[y+0][x+0] == 'S' &&
                     strings[y+1][x+1] == 'A' &&
                     strings[y+2][x+2] == 'M' &&
                     strings[y+3][x+3] == 'X')) {
                    sum += 1;
                }
                if(
                   (strings[y+0][x+3] == 'X' &&
                    strings[y+1][x+2] == 'M' &&
                    strings[y+2][x+1] == 'A' &&
                    strings[y+3][x+0] == 'S')  ||
                   (strings[y+0][x+3] == 'S' &&
                    strings[y+1][x+2] == 'A' &&
                    strings[y+2][x+1] == 'M' &&
                    strings[y+3][x+0] == 'X')) {
                    sum += 1;
                }
            }

            x += 1;
        }
    }
    
    return sum;
}

fn int solve2(String input)
{
    int sum = 0;
    Strings strings;
    strings.new_init();
    defer strings.free();
    io::printn('X');
    io::printn('M');
    io::printn('A');
    io::printn('S');
    io::printn();

    //rows
    Splitter lines = input.trim("\n").splitter("\n");
    while(try String line = lines.next()) {
        strings.push(line);
    }
    
    
    for(usz y = 0; y < strings.len(); y++) {
        String line = strings[y];
        usz x = 0;
        while(x < line.len)
        {
            if(y < (strings.len() - 2) && x < (line.len - 2)) {
                bool masFront = strings[y+0][x+0] == 'M' && strings[y+1][x+1] == 'A' && strings[y+2][x+2] == 'S';
                bool samFront = strings[y+0][x+0] == 'S' && strings[y+1][x+1] == 'A' && strings[y+2][x+2] == 'M';
                bool masBack  = strings[y+0][x+2] == 'M' && strings[y+1][x+1] == 'A' && strings[y+2][x+0] == 'S';
                bool samBack  = strings[y+0][x+2] == 'S' && strings[y+1][x+1] == 'A' && strings[y+2][x+0] == 'M';
                if((masFront || samFront) && (masBack || samBack)) {
                    sum += 1;
                }
            }

            x += 1;
        }
    }
    
    return sum;
}
