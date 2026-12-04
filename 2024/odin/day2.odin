package main

import "core:os"
import "core:fmt"
import "core:strings"
import "core:slice"
import "core:strconv"

main :: proc() {
	if true {
			data :=
		`7 6 4 2 1
1 2 7 8 9
9 7 6 2 1
1 3 2 4 5
8 6 4 4 1
1 3 6 7 9`
		solution1(string(data))
	}
	else {
		//fmt.println(data)
		data, ok := os.read_entire_file("../inputs/day2.txt", context.allocator)
		if !ok {
			fmt.println("Error reading file");
			return
		}
		defer delete(data, context.allocator)

		solution1(string(data))
	}

	//solution2(string(data))
}


solution1 :: proc(data: string) {
	it := string(data)
	list1 := make([dynamic][]int)
	for line in strings.split_lines_iterator(&it) {
		strs := strings.split(line, " ")
		defer delete(strs)
		nums := make([dynamic]int, 0, len(strs))

		for str in strs {
			num, ok := strconv.parse_int(str)
			if !ok {
				fmt.println("failed to parse int from str '", str, "' ", line);
			}
			append(&nums, num)
		}
		append(&list1, nums[0:])
	}
	//fmt.println(list1)


	lastDiff := 0
	sum := 0
	for nums in list1 {
		count := safeCount(nums)
		if count == (len(nums)-1) {
			sum += 1;
		}
		else {

			sum += 1;
			//fmt.println("Failed: ", nums)
		}
	}
	fmt.println("sum: ", sum)

	for l in list1 {
		delete(l)
	}
	delete(list1)
}

safeCount :: proc(nums: []int) -> int {
	diffs := make([dynamic]int, 0, len(nums))
	defer delete(diffs)

	for i in 1..<len(nums) {
		diff := nums[i] - nums[i-1]
		append(&diffs, diff)
	}


	safe := 0
	neg := diffs[0] < 0

	for diff in diffs {
		if 0 > diff && diff >= -3 {
			if neg {
				safe += 1
			}
		}
		if(3 >= diff && diff > 0) {
			if !neg {
				safe += 1
			}
		}
	}
	return safe
}

safeCheck :: proc(nums: []int) -> int {
	diffs := make([dynamic]int, 0, len(nums))
	defer delete(diffs)

	for i in 1..<len(nums) {
		diff := nums[i] - nums[i-1]
		append(&diffs, diff)
	}


	safe := 0
	neg := diffs[0] < 0

	for diff in diffs {
		if 0 > diff && diff >= -3 {
			if neg {
				safe += 1
			}
		}
		if(3 >= diff && diff > 0) {
			if !neg {
				safe += 1
			}
		}
	}
	return safe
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
