<?php declare(strict_types=1);

$testInput = file_get_contents('../inputs/day6-test.txt');
$input = file_get_contents('../inputs/day6.txt');

solve1($testInput);
//solve1($input);
//solve2($testInput);
//solve2($input);

function solve1(string $input): int
{
	echo "Solving!!!".PHP_EOL;
	$res = explode("\n\n", $input, 2);
	$lines = explode("\n", $res[1]);
	$sum = 0;
	foreach ($lines as $line) {
		$nums = explode(',', $line);
	}

	echo PHP_EOL.'Sum: '.$sum.PHP_EOL;

	return $sum;
}

function solve2(string $input): int
{
	echo "Solving part 2".PHP_EOL;
	$res = explode("\n\n", $input, 2);
	$lines = explode("\n", $res[1]);
	$sum = 0;
	foreach ($lines as $line) {
		$nums = explode(',', $line);
	}

	echo PHP_EOL.'Sum: '.$sum.PHP_EOL;

	return $sum;
}
