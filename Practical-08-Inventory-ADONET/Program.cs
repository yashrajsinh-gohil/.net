using InventoryManagementADO.Data;
var builder = WebApplication.CreateBuilder(args);
builder.Services.AddControllersWithViews();
builder.Services.AddScoped<InventoryRepository>();
var app = builder.Build();
using (var scope = app.Services.CreateScope())
await scope.ServiceProvider
.GetRequiredService<InventoryRepository>()
.InitializeDatabaseAsync();
if (!app.Environment.IsDevelopment())
{
    app.UseExceptionHandler("/Home/Error");
    app.UseHsts();
}
app.UseHttpsRedirection();
app.UseStaticFiles();
app.UseRouting();
app.MapControllerRoute(
name: "default",
pattern: "{controller=Inventory}/{action=Index}/{id?}");
app.Run();
