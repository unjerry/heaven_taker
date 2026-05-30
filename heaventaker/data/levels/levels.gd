class_name LevelsData
extends RefCounted

const LEVELS := [
	{
		"steps": 8,
		"map": [
			"########",
			"#P....A#",
			"#..B...#",
			"#......#",
			"########",
		],
		"character_name": "Gatekeeper",
		"dialogue": "You reached the gate.",
		"choices": [
			{
				"text": "I brought coffee.",
				"is_correct": true,
			},
			{
				"text": "Rules are optional.",
				"is_correct": false,
			},
		],
	},
	{
		"steps": 12,
		"map": [
			"########",
			"#P.B..A#",
			"#..##..#",
			"#......#",
			"########",
		],
		"character_name": "Judgement ",
		"dialogue": "You crossed the trial.",
		"choices": [
			{
				"text": "I brought coffee.",
				"is_correct": true,
			},
			{
				"text": "Rules are optional.",
				"is_correct": false,
			},
		],
	},
	{
		"steps": 14,
		"map": [
			"########",
			"#P.B...#",
			"#..B.A.#",
			"#......#",
			"########",
		],
		"character_name": "Archivist ",
		"dialogue": "Your route has been recorded.",
		"choices": [
			{
				"text": "I brought coffee.",
				"is_correct": true,
			},
			{
				"text": "Rules are optional.",
				"is_correct": false,
			},
		],
	},
	{
		"steps": 16,
		"map": [
			"########",
			"#P..B.A#",
			"#.##...#",
			"#..B...#",
			"########",
		],
		"character_name": "Seraph Knight",
		"dialogue": "Your movement was acceptable.",
		"choices": [
			{
				"text": "I brought coffee.",
				"is_correct": true,
			},
			{
				"text": "Rules are optional.",
				"is_correct": false,
			},
		],
	},
	{
		"steps": 18,
		"map": [
			"########",
			"#P.B...#",
			"#..##A.#",
			"#..B...#",
			"########",
		],
		"character_name": "Slacker Angel",
		"dialogue": "You actually made it here.",
		"choices": [
			{
				"text": "I brought coffee.",
				"is_correct": true,
			},
			{
				"text": "Rules are optional.",
				"is_correct": false,
			},
		],
	},
]
