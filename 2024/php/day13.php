<?php declare(strict_types=1);

$input = file_get_contents('../inputs/day13-test.txt');
solution($input);
$input = file_get_contents('../inputs/day13.txt');

$start = microtime(true);
solution($input);
echo "time: ". (microtime(true) - $start).PHP_EOL;



function solution(string $input)
{
	$blocks = explode("\n\n", $input);
	$machines = [];
	foreach ($blocks as $block) {
		[$buttonA, $buttonB, $price] = explode("\n", trim($block), 3);
		sscanf($buttonA, "Button A: X+%d, Y+%d", $aX, $aY);
		sscanf($buttonB, "Button B: X+%d, Y+%d", $bX, $bY);
		sscanf($price, "Prize: X=%d, Y=%d", $pX, $pY);
		$a = 100;
		$possibleWins = [];
		while ($a > 0) {
			$acX = (int)($aX * $a);
			$acY = (int)($aY * $a);
			if (
				($pX - $acX) % $bX === 0 &&
				($pY - $acY) % $bY === 0
			) {
				$b = (int)(($pY - $acY) / $bY);
				$testX = (int)($aX * $a + $bX * $b);
				$testY = (int)($aY * $a + $bY * $b);
				if($testX === $pX && $testY === $pY &&
					$a <= 100 && 2 < $b && $b <= 100) {
					$possibleWins[] = [$a, $b, ($a*3)+$b];
				}
			}
			$a--;
		}
		if(count($possibleWins) > 1) {
			var_dump($possibleWins);
			die($block);
		}
		$machines[] = $possibleWins;
	}

	$moreCount = 0;
	$oneCount = 0;
	$nullCount = 0;
	$sum = 0;
	foreach ($machines as $machine) {
		$sum += array_reduce($machine, function($carry, $w) {
			if($carry > 0 && $w[2] >= $carry) return $carry;
			//if($w[0] > 100 || $w[1] > 100) return $carry;
			return $w[2];
		}, 0);

		/*
		$c = count($machine);
		if($c === 1) {
			$oneCount++;
			if($machine[0][0] > 100 || $machine[0][1] > 100) {
				print("Got machine with button count higher then 100\n");
			}
			else
				$sum += $machine[0][2];
		}
		else if($c > 1) {
			$moreCount++;
			//print("Got machine many possible wins\n");
		}
		else {
			$nullCount++;
		}
		*/
	}

	echo "one: $oneCount more: $moreCount none: $nullCount\n";

	echo "result: " . $sum . PHP_EOL;
	echo PHP_EOL;
}


