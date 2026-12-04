<?php declare(strict_types=1);

$testInput = file_get_contents('../inputs/day5-test.txt');
$input = file_get_contents('../inputs/day5.txt');
solve2($input);

//solve1($input);

die("test2");
//assert( === 143);
//echo solve1($input);
//assert(solve2($testInput) === 0);
//echo solve2($input);

function solve1(string $input): int
{
	echo "Solving!!!".PHP_EOL;
	$res = explode("\n\n", $input, 2);
	$rules = array_map(fn($r)=> explode('|',$r, 2),explode("\n", $res[0]));
	$lines = explode("\n", $res[1]);
	$sum = 0;
	foreach ($lines as $line) {
		$nums = explode(',', $line);
		$valid = true;
		foreach($rules as $rule)
		{
			if(!in_array($rule[0], $nums) || !in_array($rule[1], $nums)) continue;
			$first = array_find_key($nums, fn($n) => $n == $rule[0]);
			$second = array_find_key($nums, fn($n) => $n == $rule[1]);
			if($first > $second) {
				$valid = false;
			}
		}
		if($valid) {
			$middle = (int)floor(count($nums)/2);
			$sum += intval($nums[$middle]);
		}
	}

	echo PHP_EOL.'Sum: '.$sum.PHP_EOL;

	return $sum;
}

function solve2(string $input): int
{
	echo "Solving part 2".PHP_EOL;
	$res = explode("\n\n", $input, 2);
	$rules = array_map(fn($r)=> explode('|',$r, 2),explode("\n", $res[0]));
	$lines = explode("\n", $res[1]);
	$sum = 0;
	foreach ($lines as $line) {
		$nums = explode(',', $line);

		$valid = true;
		foreach($rules as $rule)
		{
			if(!in_array($rule[0], $nums) || !in_array($rule[1], $nums)) continue;
			$first = array_find_key($nums, fn($n) => $n == $rule[0]);
			$second = array_find_key($nums, fn($n) => $n == $rule[1]);
			if($first > $second) {
				$valid = false;
			}
		}
		if(!$valid) {
			$allValid = false;
			while(!$allValid)
			{
				$valid = true;
				foreach($rules as $rule)
				{
					if(!in_array($rule[0], $nums) || !in_array($rule[1], $nums)) continue;
					$first = array_find_key($nums, fn($n) => $n == $rule[0]);
					$second = array_find_key($nums, fn($n) => $n == $rule[1]);
					if($first > $second) {
						$valid = false;
						$tmp = $nums[$first];
						$nums[$first] = $nums[$second];
						$nums[$second] = $tmp;
					}
				}
				if($valid) {
					$allValid = true;
				}
			}

			$middle = (int)floor(count($nums)/2);
			$sum += intval($nums[$middle]);
		}
	}

	echo PHP_EOL.'Sum: '.$sum.PHP_EOL;

	return $sum;
}
