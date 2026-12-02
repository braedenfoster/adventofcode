import "input.txt" as input : Str

main! = |_| {
	counted_ids = input
		.split_on("\n")
		.fold(
			Dict.empty(),
			|counts, l| match U64.from_str(l) {
				Ok(id) => counts.update(
					id,
					|current| match current {
						Ok(c) => Ok(c + 1)
						Err(Missing) => Ok(1)
					},
				)
				Err(_) => counts
			},
		).to_list()

	top_three_ids = counted_ids.sort_by(|(_, count)| count).take_last(3)
		.fold(1, |acc, (id, _)| acc * id)

	top_bottom_ids = counted_ids.sort_by(|(_, count)| count).take_first(3)
		.fold(1, |acc, (id, _)| acc * id)

	echo!("Top three Ids: ${top_three_ids.to_str()} | Top bottom Ids: ${top_bottom_ids.to_str()}\n")

	Ok({})
}
