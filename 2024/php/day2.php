<?php declare(strict_types=1);

//need to fix this day, got deleted with the old project

//$testInput = file_get_contents('../inputs/day2-test.txt');
//$input = file_get_contents('../inputs/day2.txt');

//$testResult1 = solve1($testInput);
//assert($testResult1 === 2);
//echo "test1:" . $testResult1.PHP_EOL;
//$testResult2 = solve2($testInput);
//echo "test2:" . $testResult2.PHP_EOL;
//assert($testResult2 === 4);

//echo "Solution 1:" . solve1($input).PHP_EOL;
//echo "Solution 2:" . solve2($input).PHP_EOL;

$input = file_get_contents('../inputs/day2-adam.txt');
echo "Solution 2: " . solve2($input).PHP_EOL;

function solve1(string $input): int
{
	$lines = explode("\n", $input);
	$sum = 0;
	foreach($lines as $line) {
		$nums = array_map('intval', explode(" ", $line));
		if (isSafe(diff($nums))) {
			$sum += 1;
		}
	}

	return $sum;
}


function diff(array $in): array
{
	$out = [];
	for($i = 1; $i < count($in); $i++)
	{
		$out[] = $in[$i] - $in[$i-1];
	}
	return $out;
}

function solve2(string $input): int
{
	$lines = explode("\n", $input);
	$sum = 0;
	foreach($lines as $line)
	{
		$nums = array_map('intval',explode(" ", $line));

		if (isSafe(diff($nums))) {
			$sum += 1;
		}
		else {
			$safe = false;
			for($i = 0; $i < count($nums); $i++)
			{
				if(isSafe(diff(exclude($nums, $i))))
				{
					$safe = true;
					break;
				}
			}
			if($safe) {
				$sum += 1;
			}
		}
	}

	return $sum;
}

function isSafe(array $arr)
{
	$first = $arr[0];
	if($first < 0) {
		foreach($arr as $v)
		{
			if($v < -3 || $v > -1) return false;
		}
		return true;
	}
	else if ($first > 0) {
		foreach($arr as $v)
		{
			if($v > 3 || $v < 1) return false;
		}
		return true;
	}

	return false;
}

function exclude(array $arr, $index)
{
	$out = [];
	foreach($arr as $k => $v)
	{
		if($k == $index) continue;
		$out[] = $v;
	}
	return $out;
}
