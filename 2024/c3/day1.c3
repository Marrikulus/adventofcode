import std::io;
import std::sort;
import std::collections::list;
import std::collections::map;

def NumList = List(<int>);
def CountMap = HashMap(<int, int>);

fn void! main()
{
    NumList list1;
    //NumList list2;
    CountMap map;
    list1.new_init();
    //list2.new_init();
    map.new_init();
    defer list1.free();
    //defer list2.free();
    defer map.free();

    String file = (String)io::file::load_temp("../inputs/day1.txt")!;
    Splitter lines = file.trim("\n").splitter("\n");
    while(try String s = lines.next()) {
        if(s.len == 0) continue;
        String[] ble = s.split("   ", 2);
        io::printfn("%s - %s", ble[0],  ble[1]);
        list1.push(ble[0].to_int()!);

        int num = ble[1].to_int()!;

        int count = map.get(num) ?? 0;
        map.set(num, count+1);
    }

    //sort::quicksort(list1);
    //sort::quicksort(list2);

    //int sum = 0;
    //foreach( index,  val : list1) {
    //    sum += $$abs(val - list2[index]);
    //    //io::printfn("%d - %d", val, list2[index]);
    //}
    //io::printfn("%d", sum);
    int sum = 0;
    foreach( index,  val : list1) {
        int count = map.get(val) ?? 0;
        sum += val * count;
    }
    io::printfn("%d", sum);
}
