import { loginToBackend, getCachedBackendUser, getBackendCurrentUser } from './backendClient';

const LOGIN_NAME_KEY = 'wangxing_login_name';
const AUTO_LOGIN_ATTEMPTED_KEY = 'wangxing_auto_login_attempted';

export function getSavedLoginName(): string | null {
  return localStorage.getItem(LOGIN_NAME_KEY);
}

export function saveLoginName(name: string): void {
  localStorage.setItem(LOGIN_NAME_KEY, name);
}

export function clearLoginName(): void {
  localStorage.removeItem(LOGIN_NAME_KEY);
}

export async function tryAutoLogin(): Promise<boolean> {
  // 1. Check if we already have a valid session
  const cached = getCachedBackendUser();
  if (cached) {
    const fresh = await getBackendCurrentUser().catch(() => null);
    if (fresh) return true;
  }

  // 2. Try re-login with saved name
  const savedName = getSavedLoginName();
  if (!savedName) return false;

  try {
    await loginToBackend({
      code: `auto_login_${savedName.toLowerCase()}_${Date.now()}`,
      nickName: savedName,
    });
    return true;
  } catch {
    return false;
  }
}

export function hasPetInStorage(): boolean {
  for (let i = 0; i < localStorage.length; i++) {
    const key = localStorage.key(i);
    if (key && key.includes('wangxing_pet_v2')) return true;
  }
  return false;
}
