# API Integration Report

## 1. GitHub API

The GitHub REST API was used to retrieve public profile information.

API URL:
https://api.github.com/users/Aarohi008

Information retrieved:
- GitHub username
- Public repositories
- Followers
- Account creation date

## 2. JSONPlaceholder API

JSONPlaceholder is a free fake REST API used for testing.

API URL:
https://jsonplaceholder.typicode.com/posts

A total of 100 sample posts were downloaded successfully.

## 3. Tools Used

- curl: To send HTTP requests and download API data.
- jq: To read, filter and format JSON data.

## 4. HTTP Status Codes

- 200: Request successful.
- 404: Resource not found.

## 5. Conclusion

Both APIs were accessed successfully. The returned JSON data was saved in the API folder and processed using jq.
