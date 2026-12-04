package main

import "core:os"
import "core:fmt"
import "core:strings"
import "core:slice"
import "core:strconv"

main :: proc() {
	//data := "3   4\n4   3\n2   5\n1   3\n3   9\n3   3"
	data, ok := os.read_entire_file("../inputs/day1.txt", context.allocator)
	if !ok {
		fmt.println("Error reading file");
		return
	}
	defer delete(data, context.allocator)

	//solution1(data)
	solution2(string(data))
}


solution1 :: proc(data: string) {
	list1 := make([dynamic]int)
	defer delete(list1)
	list2 := make([dynamic]int)
	defer delete(list2)
	it := string(data)
	for line in strings.split_lines_iterator(&it) {
		nums := strings.split(line, "   ")
		num1, ok := strconv.parse_int(nums[0])
		if !ok {
			fmt.println("failed to parse num1", nums[0]);
		}
		append(&list1, num1)
		num2, ok2 := strconv.parse_int(nums[1])
		if !ok2 {
			fmt.println("failed to parse num2", nums[1]);
		}
		append(&list2, num2)
	}


	slice.sort(list1[0:])
	slice.sort(list2[0:])
	sum := 0
	for i in 0..<max(len(list1), len(list2)) {
		sum += abs(list1[i] - list2[i]);
	}
	fmt.println("sum: ", sum)
}

solution2 :: proc(data: string) {
	list1 := make([dynamic]int)
	defer delete(list1)
	list2 := make([dynamic]int)
	defer delete(list2)
	it := string(data)
	for line in strings.split_lines_iterator(&it) {
		nums := strings.split(line, "   ")
		num1, ok := strconv.parse_int(nums[0])
		if !ok {
			fmt.println("failed to parse num1", nums[0]);
		}
		append(&list1, num1)
		num2, ok2 := strconv.parse_int(nums[1])
		if !ok2 {
			fmt.println("failed to parse num2", nums[1]);
		}
		append(&list2, num2)
	}

	counts := make(map[int]int)
	for num in list2 {
		if num in counts {
			counts[num] += 1
		} else {
			counts[num] = 1
		}
	}

	sum := 0
	for i in list1 {
		count := counts[i] or_else 0
		sum += i * count;
	}
	fmt.println("sum: ", sum)
}