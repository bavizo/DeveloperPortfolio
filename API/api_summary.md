# REST API Exploration Summary

## GitHub User API (`https://api.github.com/users/bavizo`)

- **Username:** `bavizo`
- **Profile URL:** https://github.com/bavizo
- **Summary:** Fetched user profile metadata including public repository count, followers, and account creation timestamp via HTTP `GET` request using `curl`.

## JSONPlaceholder Posts API (`https://jsonplaceholder.typicode.com/posts`)

- **Total Records:** 100 sample post objects
- **Structure:** Each item contains `userId`, `id`, `title`, and `body`.

## Key Learnings

1. **HTTP Status Codes:** `200 OK` indicates a successful GET response; `404 Not Found` occurs when a requested resource or username does not exist.
2. **CLI JSON Processing:** Using `curl -s` allows clean retrieval of REST API JSON responses directly inside Linux shell workflows.
