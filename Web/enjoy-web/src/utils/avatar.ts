// Adventurer by Lisa Wischofsky, CC BY 4.0 — https://www.dicebear.com/styles/adventurer/
const backgrounds = ['ffdfbf', 'c0aede', 'b6e3f4', 'ffd5dc', 'c9f2dd', 'fff0b8', 'd4ddff', 'ffcfc2'];

function chibiAvatar(seed: string, index: number) {
  const color = backgrounds[index % backgrounds.length];
  return `https://api.dicebear.com/9.x/adventurer/svg?seed=${encodeURIComponent(seed)}&backgroundColor=${color}`;
}

export const AVATAR_PRESETS = ['Dora', 'Ewan', 'Chiara', 'Evren', 'Iva', 'Leo', 'Bente', 'Kai'].map(chibiAvatar);

export function resolveAvatar(url?: string | null, userId?: number) {
  const value = url?.trim();
  if (value && !/^https:\/\/api\.dicebear\.com\/[^/]+\/bottts\//i.test(value)) return value;
  return userId ? chibiAvatar(`Enjoy-${userId}`, userId) : AVATAR_PRESETS[0];
}
