using Dapper;
using Microsoft.Data.SqlClient;

var builder = WebApplication.CreateBuilder(args);

var app = builder.Build();

app.MapGet("/", () => "OK - MyAspNetApp is running.");

app.MapGet("/customers", async (IConfiguration config) =>
{
    var connStr = config.GetConnectionString("Default")
                 ?? throw new InvalidOperationException("Missing connection string.");

    using var conn = new SqlConnection(connStr);
    var rows = await conn.QueryAsync<Customer>(
        "SELECT Id, Name, Email FROM dbo.Customers ORDER BY Id");

    return Results.Ok(rows);
});

app.Run();

record Customer(int Id, string Name, string Email);
