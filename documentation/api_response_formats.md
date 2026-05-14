# PawPlan API Response Formats

Important note:

- User and mobile-facing APIs now follow a **generic wrapper** style.
- Admin and super-admin APIs keep the existing admin response format.
- This means the backend currently has **two response styles by design**.

This document explains the standard response shapes used across the PawPlan backend.

It is written for:

- mobile frontend developers
- admin portal developers
- backend developers adding new APIs
- QA team members validating API behavior

The goal is consistency. When new APIs are added, they should follow the same response patterns unless there is a strong reason not to.

---

## 1. General Response Style

There are now two main API response contracts:

1. **User / mobile contract**
2. **Admin / super admin contract**

The mobile contract is now the preferred generic style for user-facing APIs.

### 1.1 User / mobile success wrapper

```json
{
  "message": "Success",
  "data": {}
}
```

### 1.2 User / mobile paginated wrapper

```json
{
  "message": "Success",
  "data": {
    "items": [],
    "meta": {
      "total": 0,
      "page": 1,
      "limit": 20,
      "totalPages": 1,
      "hasNextPage": false,
      "hasPreviousPage": false
    }
  }
}
```

### 1.3 User / mobile error wrapper

```json
{
  "statusCode": 400,
  "message": "Error message",
  "issues": {},
  "details": {}
}
```

In practice, `issues` and `details` may be omitted when they are not needed.

### 1.4 Admin / super admin response style

Admin APIs still use the older explicit-key shape such as:

```json
{
  "course": {}
}
```

or:

```json
{
  "courses": [],
  "meta": {}
}
```

This split is intentional so user/mobile APIs can be standardized without disturbing the admin portal.

Most PawPlan APIs return **JSON objects**.

The backend usually wraps the main resource in a named key.

Examples:

```json
{
  "user": {
    "id": "clx123",
    "email": "user@pawplan.com"
  }
}
```

```json
{
  "course": {
    "id": "course_123",
    "title": "Recall Foundations"
  }
}
```

```json
{
  "quote": {
    "id": "quote_123",
    "text": "Consistency builds trust."
  }
}
```

For list endpoints, the backend returns:

```json
{
  "itemsKey": [],
  "meta": {}
}
```

Where `itemsKey` depends on the endpoint, for example:

- `courses`
- `users`
- `admins`
- `reports`
- `quotes`
- `breeds`
- `trainingGoals`
- `logs`
- `enrollments`

---

## 2. Success Response Formats

### 2.1 Standard single-item success

Most read, create, or update endpoints return:

```json
{
  "<resourceKey>": {
    "...": "..."
  }
}
```

Examples:

```json
{
  "user": {
    "id": "usr_1",
    "email": "user@pawplan.com",
    "dogName": "Milo"
  }
}
```

```json
{
  "admin": {
    "id": "adm_1",
    "email": "trainer@pawplan.com",
    "role": "ADMIN"
  }
}
```

```json
{
  "report": {
    "id": "rep_1",
    "status": "OPEN"
  }
}
```

### 2.2 Standard list success

Paginated list APIs return:

```json
{
  "<listKey>": [
    {}
  ],
  "meta": {
    "total": 0,
    "page": 1,
    "limit": 20,
    "totalPages": 1,
    "hasNextPage": false,
    "hasPreviousPage": false
  }
}
```

Example:

```json
{
  "courses": [
    {
      "id": "course_1",
      "title": "Recall Foundations"
    }
  ],
  "meta": {
    "total": 1,
    "page": 1,
    "limit": 12,
    "totalPages": 1,
    "hasNextPage": false,
    "hasPreviousPage": false
  }
}
```

### 2.3 Direct success object

A few APIs return a direct object rather than wrapping under a named key.

Examples:

#### Admin login

```json
{
  "admin": {
    "id": "adm_1",
    "email": "admin@pawplan.com",
    "role": "SUPER_ADMIN"
  },
  "token": "jwt-token"
}
```

#### OTP verify

```json
{
  "user": {
    "id": "usr_1",
    "email": "user@pawplan.com",
    "isProfileCompleted": false
  },
  "token": "jwt-token"
}
```

#### Progress or resume style endpoints

These may return the object directly if the response is already domain-specific:

```json
{
  "currentLectureId": "lec_1",
  "currentStepId": "step_3",
  "progressPercent": 42
}
```

---

## 3. Pagination Format

All paginated endpoints should return the same `meta` format.

### Meta structure

```json
{
  "meta": {
    "total": 42,
    "page": 2,
    "limit": 10,
    "totalPages": 5,
    "hasNextPage": true,
    "hasPreviousPage": true
  }
}
```

### Meaning of each field

- `total`: total matching records in database
- `page`: current page number
- `limit`: number of records requested per page
- `totalPages`: total pages based on `total` and `limit`
- `hasNextPage`: `true` if more pages exist after current page
- `hasPreviousPage`: `true` if page is greater than `1`

### Pagination request query params

Most paginated APIs accept:

```text
?page=1&limit=20
```

Rules:

- `page` minimum is `1`
- `limit` minimum is `1`
- `limit` maximum is `100`
- default `page` is `1`
- default `limit` is usually `20`, but some endpoints override with their own request values in frontend usage

### Common paginated endpoints

- `GET /api/courses`
- `GET /api/courses/my-courses`
- `GET /api/admin/courses`
- `GET /api/admin/courses-pending-approval`
- `GET /api/admin/trainers`
- `GET /api/admin/users`
- `GET /api/admin/course-reports`
- `GET /api/admin/quotes`
- `GET /api/admin/audit-logs`
- `GET /api/breeds`
- `GET /api/training-goals`

---

## 4. Create Response Format

Successful create endpoints usually return:

- `201 Created`
- JSON body with created resource

Example:

```json
{
  "course": {
    "id": "course_1",
    "title": "Recall Foundations"
  }
}
```

Common create endpoints:

- create course
- create lecture
- create step
- create daily task
- create breed
- create training goal
- create quote
- create trainer
- join course
- report course
- upload file

---

## 5. Update Response Format

Successful update endpoints usually return:

- `200 OK`
- updated resource in JSON body

Example:

```json
{
  "user": {
    "id": "usr_1",
    "email": "user@pawplan.com",
    "dogName": "Luna"
  }
}
```

Some action-style updates also return the updated resource:

- approve course -> updated `course`
- reject course -> updated `course`
- freeze trainer -> updated `admin`
- freeze user -> updated `user`
- resolve report -> updated `report`

---

## 6. Delete Response Format

Delete endpoints commonly return:

- `204 No Content`
- empty response body

Example:

```http
204 No Content
```

Common delete endpoints:

- delete breed
- delete training goal
- delete quote
- delete lecture
- delete step
- delete daily task
- delete user
- delete course

Frontend note:

- do not expect JSON on `204`
- simply treat `204` as success

---

## 7. Upload Response Format

Upload APIs return `201 Created` with file location details.

Current upload shape:

```json
{
  "url": "https://cdn.example.com/path/to/file.jpg",
  "key": "path/to/file.jpg"
}
```

This format is used for:

- profile image upload
- course thumbnail upload
- course video upload

Why both fields matter:

- `url`: frontend can display or preview immediately
- `key`: backend can store provider-specific object reference for future replacement/deletion

---

## 8. Authentication Response Format

### 8.1 User OTP request / resend

Usually returns a success message style object.

Example shape:

```json
{
  "message": "OTP sent successfully"
}
```

### 8.2 User OTP verify

Returns user + token:

```json
{
  "user": {
    "id": "usr_1",
    "email": "user@pawplan.com",
    "isProfileCompleted": false
  },
  "token": "jwt-token"
}
```

### 8.3 Admin login

Returns admin + token:

```json
{
  "admin": {
    "id": "adm_1",
    "email": "admin@pawplan.com",
    "role": "SUPER_ADMIN"
  },
  "token": "jwt-token"
}
```

---

## 9. Error Response Format

All handled errors should return:

```json
{
  "statusCode": 400,
  "message": "Something went wrong"
}
```

Sometimes errors also include `details` or `issues`.

### 9.1 Generic application error

Returned from `ApiError`:

```json
{
  "statusCode": 403,
  "message": "Super admin access required",
  "details": null
}
```

### 9.2 Validation error

Validation failures use:

```json
{
  "statusCode": 400,
  "message": "Validation failed",
  "issues": {
    "formErrors": [],
    "fieldErrors": {
      "email": [
        "Invalid email"
      ]
    }
  }
}
```

This usually happens when request body, params, or query do not match Zod schema.

### 9.3 Upload error

Upload failures return:

```json
{
  "statusCode": 400,
  "message": "Image file is too large"
}
```

or:

```json
{
  "statusCode": 400,
  "message": "Video file is too large"
}
```

or:

```json
{
  "statusCode": 400,
  "message": "Invalid upload"
}
```

### 9.4 Server error

Unhandled internal errors return:

```json
{
  "statusCode": 500,
  "message": "Something went wrong"
}
```

---

## 10. Common Error States By Status Code

### `400 Bad Request`

Used for:

- validation errors
- malformed request body
- invalid file upload
- invalid course action state

Example:

```json
{
  "statusCode": 400,
  "message": "Validation failed"
}
```

### `401 Unauthorized`

Used for:

- invalid user token
- invalid admin token
- invalid login credentials
- invalid OTP

Example:

```json
{
  "statusCode": 401,
  "message": "Invalid admin credentials"
}
```

### `403 Forbidden`

Used for:

- role does not have permission
- trainer trying to access super admin API
- blocked/frozen user trying to use protected APIs

Example:

```json
{
  "statusCode": 403,
  "message": "Super admin access required"
}
```

### `404 Not Found`

Used when resource does not exist.

Example:

```json
{
  "statusCode": 404,
  "message": "Trainer not found"
}
```

Also for unknown route:

```json
{
  "statusCode": 404,
  "message": "Route not found"
}
```

### `429 Too Many Requests`

Used by rate-limited endpoints.

Example:

```json
{
  "statusCode": 429,
  "message": "Too many admin login attempts. Please try again in a few minutes.",
  "details": {
    "retryAfterSeconds": 123
  }
}
```

This is especially relevant for:

- request OTP
- resend OTP
- verify OTP
- admin login

### `500 Internal Server Error`

Fallback server error:

```json
{
  "statusCode": 500,
  "message": "Something went wrong"
}
```

---

## 11. Empty-State Response Rules

For list endpoints with no data:

```json
{
  "courses": [],
  "meta": {
    "total": 0,
    "page": 1,
    "limit": 12,
    "totalPages": 1,
    "hasNextPage": false,
    "hasPreviousPage": false
  }
}
```

Important:

- empty list is still a success
- frontend should not treat this as an error

---

## 12. Action-Oriented Response Examples

### Freeze user

```json
{
  "user": {
    "id": "usr_1",
    "isFrozen": true,
    "freezeReason": "Abusive behavior"
  }
}
```

### Approve course

```json
{
  "course": {
    "id": "course_1",
    "approvalStatus": "APPROVED",
    "isPublished": true
  }
}
```

### Reject course

```json
{
  "course": {
    "id": "course_1",
    "approvalStatus": "REJECTED",
    "rejectionReason": "Please add clearer daily tasks."
  }
}
```

### Resolve report

```json
{
  "report": {
    "id": "report_1",
    "status": "RESOLVED",
    "reviewNote": "Course frozen pending trainer fix."
  }
}
```

### Course join

```json
{
  "enrollment": {
    "id": "enroll_1",
    "userId": "usr_1",
    "courseId": "course_1",
    "progressPercent": 0
  }
}
```

---

## 13. Frontend Handling Recommendations

Frontend developers should assume:

### For success:

- single-item responses are wrapped
- list responses contain `meta`
- delete responses may contain no body

### For errors:

- always read `statusCode`
- always read `message`
- if available:
  - read `issues` for validation
  - read `details` for rate limit or custom context

### For pagination:

Use:

- `meta.page`
- `meta.totalPages`
- `meta.hasNextPage`
- `meta.hasPreviousPage`

Do not guess from item length alone.

---

## 14. Backend Rules For New APIs

When adding new APIs, follow these conventions:

### Single resource

Use:

```json
{
  "resource": {}
}
```

### List resource

Use:

```json
{
  "resources": [],
  "meta": {}
}
```

### Delete action

Prefer:

```http
204 No Content
```

### Business/action errors

Prefer throwing `ApiError` with:

- proper `statusCode`
- readable `message`
- optional `details`

### Validation

Use Zod so validation errors stay consistent.

---

## 15. Quick Reference

### Standard success

```json
{
  "resourceKey": {}
}
```

### Standard paginated success

```json
{
  "itemsKey": [],
  "meta": {
    "total": 0,
    "page": 1,
    "limit": 20,
    "totalPages": 1,
    "hasNextPage": false,
    "hasPreviousPage": false
  }
}
```

### Standard error

```json
{
  "statusCode": 400,
  "message": "Validation failed"
}
```

### Validation error

```json
{
  "statusCode": 400,
  "message": "Validation failed",
  "issues": {}
}
```

### Rate limit error

```json
{
  "statusCode": 429,
  "message": "Too many requests",
  "details": {
    "retryAfterSeconds": 120
  }
}
```

### Upload success

```json
{
  "url": "https://...",
  "key": "path/to/object"
}
```

---

## 16. Related Documentation

- [documentation/super_admin.md](/Users/apple/Documents/pawplan_backend/documentation/super_admin.md)
- [documentation/trainer.md](/Users/apple/Documents/pawplan_backend/documentation/trainer.md)
- [documentation/user_app.md](/Users/apple/Documents/pawplan_backend/documentation/user_app.md)
- [documentation/course_lifecycle.md](/Users/apple/Documents/pawplan_backend/documentation/course_lifecycle.md)
