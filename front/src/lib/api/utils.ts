// ============= GOT TO ERASE WHEN API WILL OPERATE

export const delay = (ms: number) => new Promise(resolve => setTimeout(resolve, ms));

export const generateId = (collection: any[]) => {
	return collection.length > 0 ? Math.max(...collection.map(i => i.id)) + 1 : 1;
};