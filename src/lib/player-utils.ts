export function displayBestFoot(bestFoot: 'left' | 'right' | 'both' | null): string {
	switch (bestFoot) {
		case 'left':
			return '왼발';
		case 'right':
			return '오른발';
		case 'both':
			return '양발';
		default:
			return '알 수 없음';
	}
}

export function returnUnknownIfZero(value: number | undefined): string | number {
	if (value === undefined || value === null || value === 0) {
		return '???';
	}
	return value;
}
