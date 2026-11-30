// key used to remember the user in sessionStorage
const STORAGE_KEY = 'gallery_user';

// one place that knows if the user is logged in
export const state = {
    loggedIn: false,
    token: null,
    user: null,
    view: 'latest',
    filter: '',
    selectedUserId: null,
    nextPage: null,
    editingId: null,
};

// save the token and user after login
export function setLoggedIn(token, user) {
    state.loggedIn = true;
    state.token = token;
    state.user = user;

    try {
        sessionStorage.setItem(STORAGE_KEY, JSON.stringify({ id: user.id, username: user.username }));
    } catch {
        // storage can be blocked in private windows, the app still works without it
    }
}

// clear everything when the user is not logged in
export function setLoggedOut() {
    state.loggedIn = false;
    state.token = null;
    state.user = null;

    try {
        sessionStorage.removeItem(STORAGE_KEY);
    } catch {
        // nothing to remove
    }
}

// read the user saved in this browser tab
export function savedUser() {
    try {
        return JSON.parse(sessionStorage.getItem(STORAGE_KEY));
    } catch {
        return null;
    }
}
