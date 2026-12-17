using Microsoft.Data.SqlClient;
using Npgsql;

namespace VinhLanguages.Models;

// EF wraps provider exceptions differently for SaveChanges, ExecuteUpdate and Commit.
internal static class DatabaseConflict
{
    public static bool Duplicate(Exception error) => error.GetBaseException() is
        SqlException { Number: 2601 or 2627 } or PostgresException { SqlState: PostgresErrorCodes.UniqueViolation };

    public static bool Concurrent(Exception error) => error.GetBaseException() is
        SqlException { Number: 1205 } or PostgresException
        {
            SqlState: PostgresErrorCodes.SerializationFailure or PostgresErrorCodes.DeadlockDetected
        };
}
