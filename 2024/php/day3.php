<?php declare(strict_types=1);

enum CommandType
{
	case Mul;
	case Enable;
	case Disable;
}
class Command
{
	public function __construct(
		public CommandType $type,
		public int $index,
		public int $left = 0,
		public int $right = 0,
		public string $debug = '',
	) {}

	public static function Mul(int $left, int $right, int $index, string $str): Command
	{
		return new self(CommandType::Mul, $index, $left, $right, $str);
	}

	public static function Enable(int $index): Command
	{
		return new self(CommandType::Enable, $index);
	}

	public static function Disable($index): Command
	{
		return new self(CommandType::Disable, $index);
	}

}

$testInput = "xmul(2,4)%&mul[3,7]!@^do_not_mul(5,5)+mul(32,64]then(mul(11,8)mul(8,5))";//file_get_contents('../inputs/day3-test.txt');
$input = file_get_contents('../inputs/day3.txt');

//assert(solve1($testInput) === 161);
solve1($input);
solve2($input);
// failed high - 161134240
//               161085926
// failed  low -   3185705
//          165992954
//assert(solve2($testInput) === 0);
//echo solve2($input);

function solve1(string $input): int
{
	$rCmds = regexCommands($input);
	$result = 0;
	foreach ($rCmds as $cmd) {
		$result += $cmd->left * $cmd->right;
	}
	echo "regex result: ".$result.PHP_EOL;

	$pCmds = parseCommands($input);
	$result = 0;
	foreach ($pCmds as $cmd) {
		$result += $cmd->left * $cmd->right;
	}
	echo "parse result: ".$result.PHP_EOL;

	//var_dump(
	//	count($rCmds),
	//	count($pCmds),
	//);

	//var_dump($pCmds[478]);

	//$rIndexes = array_map(fn($c) => $c->mul, $rCmds);
	//$pIndexes = array_map(fn($c) => $c->mul, $pCmds);
	//$count = preg_match_all('/mul\((\d+),(\d+)\)/', $input, $matches);
	//for($i = 0; $i < 685; $i++)
	//{
	//	$left = $pCmds[$i]?->index;
	//	$right = $rCmds[$i]?->index;
	//	printf("%3d: %d, %d%s\n",$i,$left,$right, $left !== $right ? ' !!!': '');
	//}
	echo $result.PHP_EOL;

	return $result;
}


function solve2(string $input): int
{
	$pCmds = parseCommandsV2($input);
	$result = 0;
	$enabled = true;
	foreach ($pCmds as $cmd) {
		if($cmd->type == CommandType::Mul && $enabled) {
			$result += $cmd->left * $cmd->right;
		}
		if($cmd->type == CommandType::Enable) {
			$enabled = true;
		}
		if($cmd->type == CommandType::Disable) {
			$enabled = false;
		}
	}
	echo "parseV2 result: ".$result.PHP_EOL;
	return 0;
}



function regexCommands($input): array
{
	$count = preg_match_all('/mul\((\d+),(\d+)\)/', $input, $matches);
	$commands = [];
	for($i = 0; $i < $count; $i++) {
		$left = intval($matches[1][$i]);
		$right = intval($matches[2][$i]);
		$commands[] = Command::Mul($left, $right,
			strpos($input, $matches[0][$i]),
			$matches[0][$i]
		);
	}
	return $commands;
}

function parseCommands(string $input): array
{
	$commands = [];

	$maxLength = strlen($input);
	$others = [];
	$muls = [];
	$index = 0;
	for (;$index < $maxLength; $index++) {
		if(substr_compare($input, 'mul(', $index, 4) !== 0) {
			continue;
		}
		$endIdx = strpos($input, ')', $index);
		$len = $endIdx+1 - $index;
		$mul = substr($input, $index, $len);
		if($len > 12){
			continue;
		}
		$muls[] = [ 'mul' => $mul, 'pos' => $index ];
	}

	foreach ($muls as $arr) {
		$mul = $arr['mul'];
		$i1 = strpos($mul, '(');
		$i2 = strpos($mul, ')');
		if ($i1 === false || $i2 === false) {
			//printf("failed paran: %s\n", $mul);
			continue;
		}
		$inside = substr($mul, $i1+1, $i2-($i1+1));


		$pair = explode(',', $inside, 2);
		if(count($pair) != 2 || !is_numeric($pair[0]) || !is_numeric($pair[1])) {
			//printf("failed count: %s\n", $mul);
			continue;
		}
		[$left, $right] = $pair;
		$cmd = Command::Mul(
			intval($left),
			intval($right),
			(int)$arr['pos'],
			$mul,
		);
		//printf("%12s: %3s, %3s : %3d, %3d\n", $mul, $left, $right, $cmd->left, $cmd->right);

		$commands[] = $cmd;
    }

    return $commands;
}


function parseCommandsV2(string $input): array
{
	$commands = [];
	$maxLength = strlen($input);
	$index = 0;
	for (;$index < $maxLength; $index++) {
		if(substr_compare($input, 'mul(', $index, 4) === 0) {
			$endIdx = strpos($input, ')', $index);
			$len = $endIdx+1 - $index;
			$mul = substr($input, $index, $len);
			if($len <= 12){
				$i1 = strpos($mul, '(');
				$i2 = strpos($mul, ')');

				$inside = substr($mul, $i1+1, $i2-($i1+1));
				$pair = explode(',', $inside, 2);
				if(count($pair) != 2 || !is_numeric($pair[0]) || !is_numeric($pair[1])) {
					continue;
				}
				[$left, $right] = $pair;
				$cmd = Command::Mul(
					intval($left),
					intval($right),
					$index,
					$mul,
				);
				$commands[] = $cmd;
			}
		}
		if(substr_compare($input, "do()", $index, 4) === 0) {
			$commands[] = Command::Enable($index);
		}
		if(substr_compare($input, "don't()", $index, 7) === 0) {
			$commands[] = Command::Disable($index);
		}
	}

	return $commands;
}
