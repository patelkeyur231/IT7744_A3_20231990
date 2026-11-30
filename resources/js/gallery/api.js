// small wrapper around XMLHttpRequest that returns a promise with the JSON response
export function request(method, url, { token = null, body = null, onProgress = null } = {}) {
    return new Promise((resolve, reject) => {
        const xhr = new XMLHttpRequest();

        xhr.open(method, url);
        xhr.setRequestHeader('Accept', 'application/json');

        // send the user's token so the API knows who is logged in
        if (token) {
            xhr.setRequestHeader('Authorization', `Bearer ${token}`);
        }

        // report how much of the upload has been sent
        if (onProgress && xhr.upload) {
            xhr.upload.addEventListener('progress', (event) => {
                if (event.lengthComputable) {
                    onProgress(Math.round((event.loaded / event.total) * 100));
                }
            });
        }

        xhr.addEventListener('load', () => {
            let data = null;

            try {
                data = xhr.responseText ? JSON.parse(xhr.responseText) : null;
            } catch {
                data = null;
            }

            // 2xx means success, anything else is an error
            if (xhr.status >= 200 && xhr.status < 300) {
                resolve(data);
            } else {
                reject({ status: xhr.status, data });
            }
        });

        xhr.addEventListener('error', () => reject({ status: 0, data: null }));

        xhr.send(body);
    });
}

// latest posts from everyone, with an optional filter
export function getLatestPosts(url = '/api/posts', filter = '') {
    const fullUrl = filter ? `${url}${url.includes('?') ? '&' : '?'}filter=${encodeURIComponent(filter)}` : url;

    return request('GET', fullUrl);
}

// posts of the logged in user
export function getMyPosts(token, url = '/api/my/posts') {
    return request('GET', url, { token });
}

// posts of another user
export function getUserPosts(userId, url = null) {
    return request('GET', url || `/api/users/${encodeURIComponent(userId)}/posts`);
}

// list of users for the "other users" dropdown
export function getUsers() {
    return request('GET', '/api/users');
}

// checks the token and returns the logged in user
export function getCurrentUser(token) {
    return request('GET', '/api/user', { token });
}

// upload a new image post
export function createPost(token, formData, onProgress) {
    return request('POST', '/api/posts', { token, body: formData, onProgress });
}

// update an existing post
export function updatePost(token, id, formData, onProgress) {
    // multipart data can't be sent with PUT, so Laravel reads _method instead
    formData.append('_method', 'PUT');

    return request('POST', `/api/posts/${encodeURIComponent(id)}`, { token, body: formData, onProgress });
}

// delete a post
export function deletePost(token, id) {
    return request('DELETE', `/api/posts/${encodeURIComponent(id)}`, { token });
}

// turns a laravel error response into one message per field
export function errorMessages(error) {
    if (error && error.status === 422 && error.data && error.data.errors) {
        const messages = {};

        Object.entries(error.data.errors).forEach(([field, list]) => {
            messages[field] = list[0];
        });

        return messages;
    }

    return {};
}
