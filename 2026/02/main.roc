import "input.txt" as input : Str

main! = |_| {
	answer_1 = travel(input.trim())
	answer_2 = rearrange(input.trim()) |> travel

	echo!("Part 1: ${answer_1.to_str()}\n")
	echo!("Part 2: ${answer_2.to_str()}\n")
	Ok({})
}

pattern = "roygbv".to_utf8()

pattern_reversed = "rvbgyo".to_utf8()

index_of = |colour| {
	match pattern.find_first_index(|c| c == colour) {
		Ok(i) => i
		Err(_) => crash "unknown colour"
	}
}

travel : Str -> U64
travel = |colours| {
	state = colours.iter_utf8().fold(
		{ pos: 0, total: 0 },
		|{ pos, total }, c| {
			target = index_of(c)
			{ pos: target, total: total + distance(pos, target) }
		},
	)
	state.total
}

distance = |pos, target| (target + pattern.len() - pos - 1) % pattern.len() + 1

rearrange : Str -> Str
rearrange = |colours| {
	bytes = colours.to_utf8()
	sorted = pattern_reversed.join_map(
		|colour| {
			List.repeat(colour, bytes.count_if(|c| c == colour))
		},
	)
	match Str.from_utf8(sorted) {
		Err(_) => crash "invalid utf8 input"
		Ok(s) => s
	}
}

expect travel("roygbv") == 11
expect travel("vbgyor") == 30
expect travel("vvvvvv") == 35

expect rearrange("rybryb") == "rrbbyy"
expect rearrange("rybryb") |> travel == 32
