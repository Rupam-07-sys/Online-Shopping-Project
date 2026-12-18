# Security Notes

## Scope

This is an educational project. A review of the current JSP/JDBC source identified security weaknesses that should be resolved before deploying it to a public environment or processing real customer data.

## Findings to address

1. **SQL injection risk:** Several JSP actions build SQL statements by concatenating request parameters into SQL strings. Use `PreparedStatement` with bound parameters for every query and update.
2. **Plain-text credentials:** The current account flow stores and compares passwords directly. Store salted password hashes using a modern password-hashing algorithm such as Argon2id or bcrypt; never store raw passwords.
3. **Hard-coded secrets:** Database connection details are embedded in `ConnectionProvider.java`, and the admin login is hard-coded in a JSP action. Move secrets to environment-based or external configuration and rotate any credentials that have been committed.
4. **Missing authorization boundaries:** Protect every admin action on the server side with an authenticated admin role check. Hiding admin links is not authorization.
5. **CSRF protection:** State-changing actions should use anti-CSRF tokens and should not be triggered by simple GET links.
6. **Output encoding:** Encode user-controlled values before rendering them into HTML to reduce cross-site scripting (XSS) risk.
7. **Session handling:** Regenerate session identifiers after authentication, configure secure cookie attributes, enforce idle timeouts, and invalidate sessions on logout.
8. **Input validation:** Validate IDs, quantities, prices, mobile numbers, addresses, and message lengths on the server. Never trust values supplied by the browser.
9. **Transport security:** Use HTTPS in any hosted deployment; do not send credentials or personal information over plain HTTP.
10. **Payment handling:** The current code records a payment method and a transaction ID from request data. Do not treat this as verified payment processing. Integrate a trusted payment provider and verify transactions server-side before marking orders paid.

## Before deployment

- [ ] Replace SQL string concatenation with parameterized queries.
- [ ] Hash passwords and migrate existing account records safely.
- [ ] Remove hard-coded database/admin credentials and rotate exposed secrets.
- [ ] Add role-based authorization checks to all admin pages and actions.
- [ ] Add CSRF protection and use POST for state-changing operations.
- [ ] Encode output and validate all input server-side.
- [ ] Harden session and cookie configuration.
- [ ] Use HTTPS and restrict database network access.
- [ ] Add tests for authentication, cart ownership, checkout, and order updates.
- [ ] Review dependency versions and keep the runtime/JDBC driver supported.

Do not use real customer information with the current codebase until these issues have been addressed.
