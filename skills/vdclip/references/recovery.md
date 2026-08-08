# Safe recovery contract

| Signal                  | Root cause                                                      | Safe next step                                        | Stop condition                     |
| ----------------------- | --------------------------------------------------------------- | ----------------------------------------------------- | ---------------------------------- |
| `conflict`              | Project changed after supplied ETag                             | Reopen, compare summary, build fresh preview          | User intent no longer maps cleanly |
| `confirmation_required` | Destructive request lacks preview token                         | Call `preview_edits`, explain diff, wait for approval | User declines                      |
| `confirmation_invalid`  | Token expired, changed, consumed, or belongs to another subject | Create fresh preview                                  | Repeated failure after reconnect   |
| `invalid_patch`         | Operation or project violates boundary schema                   | Fix named field and retry preview                     | Correct value cannot be determined |
| `forbidden`             | OAuth scope or ownership missing                                | Ask user to reconnect or choose owned resource        | Access remains absent              |
| `rate_limited`          | Request budget exhausted                                        | Follow server retry instruction                       | Retry window exceeds user goal     |
| `upstream_error`        | Backend or platform failed                                      | Read status before retrying write                     | Completion remains unknown         |
| warning with empty diff | Valid request produced no visible change                        | Explain no-op and adjust operation                    | User already has desired state     |

## Write uncertainty

After timeout or transport loss, never assume write failed. Read project summary, render status, or publish status first. Retry only when read proves operation did not complete and server marks retry safe.

## Destructive conflict

Never reuse original confirmation token. New project version means new digest and new approval context. Reopen, re-preview, show changed diff, then request approval again.
