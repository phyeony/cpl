export type PlayerAttributes = {
	pace: number; // PAC (1-99)
	shooting: number; // SHO (1-99)
	passing: number; // PAS (1-99)
	dribbling: number; // DRI (1-99)
	defending: number; // DEF (1-99)
	physical: number; // PHY (1-99)
	stamina: number; // STA (1-99)
};

export type Player = {
	id: string;
	ranks: number;
	name: string;
	nickname: string;
	overallRating: number;
	imageUrl: string;
	position: string;
	bestFoot: 'left' | 'right' | 'both';
	height: number;
	weight: number;
	club: string;
	attributes?: PlayerAttributes; // FIFA-style attributes
};
