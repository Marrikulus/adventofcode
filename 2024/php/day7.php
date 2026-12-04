<?php declare(strict_types=1);

$testInput = file_get_contents('../inputs/day7-test.txt');
$input = file_get_contents('../inputs/day7.txt');

//solve1($testInput);
//solve1($input);
//solve2($testInput);
//solve2($input);

anyCombinationEqual2([81, 40, 27], 3267);
//var_dump(anyCombinationEqual([9, 7, 18, 13], 21037));

function solve1(string $input): int
{
	echo "Solving!!!".PHP_EOL;
	$lines = explode("\n", trim($input));
	$sum = 0;
	foreach ($lines as $line) {
		[$testStr, $rest] = explode(': ', $line,2);
		$numbers = array_map('intval', explode(' ', $rest));
		$testValue = intval($testStr);
		//var_dump($testValue, $numbers);
		if(anyCombinationEqual2($numbers, $testValue)) {
			$sum += $testValue;
		}
	}

	echo PHP_EOL.'Sum: '.$sum.PHP_EOL;

	return $sum;
}

function anyCombinationEqual(array $numbers, int $testValue): bool
{
	$slotCount = count($numbers)-1;
	$combCount = 2 ** $slotCount;
	for($n = 0; $n < $combCount; $n++) {
		$sum = $numbers[0];

		for($i = 0; $i < $slotCount; $i++) {
			$res = ((1<<$i) & $n);
			if($res === 0) {
				$sum += $numbers[$i+1];
			}
			else {
				$sum *= $numbers[$i+1];
			}

			//$char = $res === 0 ? '*': '+';
			//printf("%d %d %s\n", $i, $res, $char);
			//print($char);
		}
		if($testValue === $sum) {
			return true;
		}
	}

	return false;
}

function anyCombinationEqual2(array $numbers, int $testValue): bool
{
	$ops = ['+', '*', '||'];
	$opCount = 2;
	$slotCount = count($numbers)-1;
	$allCount = ($opCount ** $slotCount);
	$i = 0;
	for ($n = 0; $n < $allCount; $n++) {
		for($j = 0; $j < $slotCount; $j++) {
			printf("%d: %d %d \n", $n, ($i+1) % (1<<$j), (1<<$j));
			$i++;
		}
	}

	return false;
}

function getChar(int $n, int $b): string
{
	return ($n & (1<<$b)) === 1 ? '+': '*';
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
