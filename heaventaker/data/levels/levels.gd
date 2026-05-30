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
		"correct_feedback": "Gatekeeper lowers her spear. Coffee is acceptable tribute.",
		"wrong_feedback": "Gatekeeper blocks the gate. Try respecting the rules first.",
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
				"text": "I am guilty, but you look like you need a break.",
				"is_correct": true,
			},
			{
				"text": "I demand a perfect score.",
				"is_correct": false,
			},
		],
		"correct_feedback": "Judgement sighs. Honesty is irritatingly effective.",
		"wrong_feedback": "Judgement raises the gavel. Demands are not evidence.",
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
				"text": "I can help sort the forms by date.",
				"is_correct": true,
			},
			{
				"text": "I shredded the archive for speed.",
				"is_correct": false,
			},
		],
		"correct_feedback": "Archivist relaxes. Proper sorting calms the records.",
		"wrong_feedback": "Archivist freezes. Never joke about archive damage.",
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
				"text": "It was tactical box maneuver practice.",
				"is_correct": true,
			},
			{
				"text": "I was running away from responsibility.",
				"is_correct": false,
			},
		],
		"correct_feedback": "Seraph Knight nods. Tactics are an acceptable excuse.",
		"wrong_feedback": "Seraph Knight points to the start. Cowardice repeats drills.",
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
				"text": "Come with me. There is coffee outside heaven.",
				"is_correct": true,
			},
			{
				"text": "Please file one more divine report.",
				"is_correct": false,
			},
		],
		"correct_feedback": "Slacker Angel stands up. Coffee beats paperwork.",
		"wrong_feedback": "Slacker Angel lies back down. Reports are where dreams go to nap.",
	},
]
