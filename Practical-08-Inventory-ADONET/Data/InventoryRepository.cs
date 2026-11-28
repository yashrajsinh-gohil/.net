using Microsoft.Data.Sqlite;
using InventoryManagementADO.Models;
namespace InventoryManagementADO.Data;
public class InventoryRepository
{
    private readonly string cs;
    public InventoryRepository(IConfiguration c)
    {
        cs = c.GetConnectionString("InventoryDb")
        ?? throw new Exception("Missing connection string");
    }
    private SqliteConnection Conn() => new(cs);
    public async Task InitializeDatabaseAsync()
    {
        await using var c = Conn();
        await c.OpenAsync();
        await using (var cmd = c.CreateCommand())
        {
            cmd.CommandText = @"CREATE TABLE IF NOT EXISTS InventoryItems(
            Id INTEGER PRIMARY KEY AUTOINCREMENT,
            ProductName TEXT NOT NULL,
            SKU TEXT NOT NULL UNIQUE,
            Category TEXT NOT NULL,
            Quantity INTEGER NOT NULL CHECK(Quantity>=0),
            UnitPrice NUMERIC NOT NULL CHECK(UnitPrice>0),
            Supplier TEXT NULL,
            CreatedAt TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP);";
            await cmd.ExecuteNonQueryAsync();
        }
        await using (var cmd = c.CreateCommand())
        {
            cmd.CommandText = "SELECT COUNT(*) FROM InventoryItems;";
            if (Convert.ToInt64(await cmd.ExecuteScalarAsync()) == 0)
            {
                cmd.CommandText = @"INSERT INTO InventoryItems
                (ProductName,SKU,Category,Quantity,UnitPrice,Supplier)
                VALUES
                ('Wireless Mouse','ELEC-001','Electronics',25,599,'ABC Traders'),
                ('Notebook','STAT-001','Stationery',100,45,'Paper World'),
                ('USB-C Cable','ELEC-002','Electronics',4,299,'Tech Supplies');";
                await cmd.ExecuteNonQueryAsync();
            }
        }
    }
    public async Task<List<InventoryItem>> GetAllAsync()
    {
        var a = new List<InventoryItem>();
        await using var c = Conn();
        await c.OpenAsync();
        await using var cmd = c.CreateCommand();
        cmd.CommandText = "SELECT * FROM InventoryItems ORDER BY Id DESC;";
        await using var r = await cmd.ExecuteReaderAsync();
        while (await r.ReadAsync())
        a.Add(Map(r));
        return a;
    }
    public async Task<InventoryItem?> GetByIdAsync(int id)
    {
        await using var c = Conn();
        await c.OpenAsync();
        await using var cmd = c.CreateCommand();
        cmd.CommandText = "SELECT * FROM InventoryItems WHERE Id=$id;";
        cmd.Parameters.AddWithValue("$id", id);
        await using var r = await cmd.ExecuteReaderAsync();
        return await r.ReadAsync() ? Map(r) : null;
    }
    public async Task<int> CreateAsync(InventoryItem x)
    {
        await using var c = Conn();
        await c.OpenAsync();
        await using var cmd = c.CreateCommand();
        cmd.CommandText = "INSERT INTO InventoryItems" +
        "(ProductName,SKU,Category,Quantity,UnitPrice,Supplier) " +
        "VALUES($n,$s,$c,$q,$p,$v);";
        Params(cmd, x);
        return await cmd.ExecuteNonQueryAsync();
    }
    public async Task<bool> UpdateAsync(InventoryItem x)
    {
        await using var c = Conn();
        await c.OpenAsync();
        await using var cmd = c.CreateCommand();
        cmd.CommandText = "UPDATE InventoryItems SET ProductName=$n,SKU=$s," +
        "Category=$c,Quantity=$q,UnitPrice=$p,Supplier=$v WHERE Id=$id;";
        Params(cmd, x);
        cmd.Parameters.AddWithValue("$id", x.Id);
        return await cmd.ExecuteNonQueryAsync() > 0;
    }
    public async Task<bool> DeleteAsync(int id)
    {
        await using var c = Conn();
        await c.OpenAsync();
        await using var cmd = c.CreateCommand();
        cmd.CommandText = "DELETE FROM InventoryItems WHERE Id=$id;";
        cmd.Parameters.AddWithValue("$id", id);
        return await cmd.ExecuteNonQueryAsync() > 0;
    }
    private static void Params(SqliteCommand cmd, InventoryItem x)
    {
        cmd.Parameters.AddWithValue("$n", x.ProductName);
        cmd.Parameters.AddWithValue("$s", x.SKU);
        cmd.Parameters.AddWithValue("$c", x.Category);
        cmd.Parameters.AddWithValue("$q", x.Quantity);
        cmd.Parameters.AddWithValue("$p", x.UnitPrice);
        cmd.Parameters.AddWithValue("$v",
        string.IsNullOrWhiteSpace(x.Supplier) ? DBNull.Value : x.Supplier);
    }
    private static InventoryItem Map(SqliteDataReader r) => new()
    {
        Id = r.GetInt32(0),
        ProductName = r.GetString(1),
        SKU = r.GetString(2),
        Category = r.GetString(3),
        Quantity = r.GetInt32(4),
        UnitPrice = Convert.ToDecimal(r.GetValue(5)),
        Supplier = r.IsDBNull(6) ? null : r.GetString(6),
        CreatedAt = DateTime.TryParse(r.GetString(7), out var d)
        ? d : DateTime.MinValue
    };
}
