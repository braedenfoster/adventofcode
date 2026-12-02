app [main!] { pf: platform "https://github.com/roc-lang/basic-cli/releases/download/0.28.1/7brgwR8YUqfeGrkdfF1V4GPPN7DnP7ftqub9KcrTEZtr.tar.zst" }

import pf.Stdout
import pf.Stderr
import pf.File
import pf.Path

run! = |args| {
	first_arg = List.get(args, 0) ? |_| ZeroArgsGiven

	reader = File.open_reader!(Path.from_os_str(first_arg)) ? |err| FileReadFailed(first_arg, err)

	counted_ids = reader
		.lines()
		.fold!(
			Dict.empty(),
			|counts, l| match parse_line(l) {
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

	Stdout.line!("Top three Ids: ${top_three_ids.to_str()} | Top bottom Ids: ${top_bottom_ids.to_str()}")
}

main! = |args| {
	match run!(args) {
		Ok(_) => Ok({})
		Err(ZeroArgsGiven) => {
			_ = Stderr.line!("Error ZeroArgsGiven:\n\tI expected one argument, but I got none.\n\tRun the app like this: `roc main.roc -- input.txt`")
			Err(Exit(1))
		}
		Err(FileReadFailed(first_arg, file_err)) => {
			_ = Stderr.line!("Error FileReadFailed:\n\tI tried to read the file at path: `${first_arg |> Str.inspect}`\n\tBut I got this error: `${file_err |> Str.inspect}`")
			Err(Exit(1))
		}
		Err(err) => Err(err)
	}
}

parse_line = |line| {
	str = line?
	U64.from_str(str)
}
