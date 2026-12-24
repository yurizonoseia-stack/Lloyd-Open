export function isElectron(): boolean {
  return typeof window !== 'undefined' && typeof window.lloydOpen !== 'undefined';
}

export function isElectronMac(): boolean {
  return isElectron() && window.lloydOpen?.platform === 'darwin';
}

export function getElectronAPI(): LloydOpenElectronAPI | null {
  return window.lloydOpen ?? null;
}
