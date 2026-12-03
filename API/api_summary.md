# API Interaction Summary

## 1. What is a REST API?

A REST API allows different applications to communicate with each other over the internet using HTTP methods. It transfers data, commonly in JSON format, between clients and servers.

## 2. HTTP Status Codes

- **200 OK:** The request was successful.
- **404 Not Found:** The requested resource could not be found.

## 3. GitHub API

The GitHub REST API was used to fetch public profile information of the GitHub user `himanshu-chaudhary1`.

The response was saved in `github_profile.json`.

## 4. JSONPlaceholder API

The JSONPlaceholder API was used to fetch sample posts. A total of 100 posts were received and saved in `sample_posts.json`.

## 5. Use of jq

`jq` is a command-line tool used to process and extract data from JSON files.

Example:

```bash
jq 'length' API/sample_posts.json
```

This command counts the total number of posts in the JSON file.

## 6. Conclusion

In this task, curl was used to fetch API responses, and jq was used to extract and analyze JSON data.
