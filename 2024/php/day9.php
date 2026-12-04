<?php declare(strict_types=1);

//$testInput = "2333133121414131402";
//solve2($testInput);

$input = file_get_contents("../inputs/day9.txt");
solve2($input);

function solve1($input)
{
	//$arr = expandString($input);
	$list = expandToChunkList($input);
	$arr = chunklistToArray($list);
	debugPrint($arr);
	compactArray($arr);
	debugPrint($arr);
	$sum = checksumArray($arr);
	echo "Sum: ".$sum."\n";
}

function solve2($input)
{
	$list = expandToChunkList($input);
	//debugPrint(chunklistToArray($list));

	$result = [];
	$movedIds = [];
	for($key = 0; $key < count($list); $key++)
	//foreach ($list as $key => $item)
	{
		$item = $list[$key];
		if($item->id !== null && !in_array($item->id, $movedIds)) {
			$result[] = $item;
		}
		else {
			$space = $item->size;
			for($end = count($list)-1; $key <= $end; --$end)
			{
				if($list[$end]->id !== null && $space >= $list[$end]->size) {
					//$endItem = array_shift($list);
					$result[] = clone $list[$end];
					$list[$end]->id = null;
					$space -= $list[$end]->size;
				}
			}
			if($space > 0) {
				$result[] = new Chunk($space);
			}
		}
	}
	//var_dump($movedIds);
	//compactChunkArray($list);
	//debugPrint(chunklistToArray($list));
	$arr = chunklistToArray($result);
	debugPrint($arr);
	$sum = checksumArray($arr);
	echo "Sum: ".$sum."\n";
}

function chunklistToArray(array $list): array
{
	$arr = [];
	foreach($list as $chunk)
	{
		for($j = 0; $j < $chunk->size; $j++) {
			$arr[] = $chunk->id;
		}
	}

	return $arr;
}


class Chunk {
	public function __construct(
		public int $size,
		public ?int $id = null
	) {}
}

function expandToChunkList($input)
{
	$list = [];
	$id = 0;
	for($i = 0; $i < strlen($input); $i++) {
		$size = (int)$input[$i];
		if($i % 2 === 0) {
			$arr[] = new Chunk($size, $id);
			$id++;
		}
		else{
			$arr[] = new Chunk($size);
		}
	}

	return $arr;
}


function checksumArray(array $arr): int
{
	$sum = 0;
	foreach($arr as $key => $value)
	{
		$sum += $key * ($value ?? 0);
	}
	return $sum;
}

function compactChunkArray(array& $arr)
{
	//var_dump()
	///$start = 0;
	///$end = count($arr)-1;
	///for(; $start <= $end; --$end)
	///{
	///	//if($arr[$end] === null) continue;
	///	while ($arr[++$start] !== null && $end !== $start) {}
	///	if($start >= $end) break;
	///

	///	//$arr[$start] = $arr[$end];
	///	//$arr[$end] = null;
	///}
}

function compactArray(array& $arr)
{
	for($start = 0,$end = count($arr)-1; $start <= $end; --$end)
	{
		if($arr[$end] === null) continue;
		while ($arr[++$start] !== null && $end !== $start) {}
		if($start >= $end) break;

		$arr[$start] = $arr[$end];
		$arr[$end] = null;
	}
}

function expandString(string $str): array
{
	$arr = [];
	$id = 0;
	for($i = 0; $i < strlen($str); $i++) {
		$num = (int)$str[$i];
		if($i % 2 === 0) {
			for($j = 0; $j < $num; $j++) {
				$arr[] = $id;
			}
			$id++;
		}
		else{
			for($j = 0; $j < $num; $j++) {
				$arr[] = null;
			}
		}
	}

	return $arr;
}

function debugPrint(array $arr)
{
	foreach ($arr as $value) {
		if(is_null($value)) {
			print('.');
		}
		else {
			print($value);
		}
	}
	print("\n");
}
