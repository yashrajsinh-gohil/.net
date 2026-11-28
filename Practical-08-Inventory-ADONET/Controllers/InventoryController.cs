using InventoryManagementADO.Data;
using InventoryManagementADO.Models;
using Microsoft.AspNetCore.Mvc;
using Microsoft.Data.Sqlite;
namespace InventoryManagementADO.Controllers;
public class InventoryController : Controller
{
    private readonly InventoryRepository repo;
    public InventoryController(InventoryRepository r) => repo = r;
    public async Task<IActionResult> Index(string? search)
    {
        var x = await repo.GetAllAsync();
        if (!string.IsNullOrWhiteSpace(search))
        x = x.Where(a =>
        a.ProductName.Contains(search, StringComparison.OrdinalIgnoreCase)
        || a.SKU.Contains(search, StringComparison.OrdinalIgnoreCase)
        || a.Category.Contains(search, StringComparison.OrdinalIgnoreCase))
        .ToList();
        ViewBag.Search = search;
        return View(x);
    }
    public IActionResult Create() => View(new InventoryItem());
    [HttpPost, ValidateAntiForgeryToken]
    public async Task<IActionResult> Create(InventoryItem x)
    {
        if (!ModelState.IsValid)
        return View(x);
        try
        {
            await repo.CreateAsync(x);
            TempData["Success"] = "Product added successfully.";
        }
        catch (SqliteException e) when (e.SqliteErrorCode == 19)
        {
            ModelState.AddModelError(nameof(x.SKU),
            "This SKU already exists.");
            return View(x);
        }
        return RedirectToAction(nameof(Index));
    }
    public async Task<IActionResult> Edit(int id)
    {
        var x = await repo.GetByIdAsync(id);
        return x == null ? NotFound() : View(x);
    }
    [HttpPost, ValidateAntiForgeryToken]
    public async Task<IActionResult> Edit(int id, InventoryItem x)
    {
        if (id != x.Id)
        return BadRequest();
        if (!ModelState.IsValid)
        return View(x);
        try
        {
            if (!await repo.UpdateAsync(x))
            return NotFound();
            TempData["Success"] = "Product updated successfully.";
        }
        catch (SqliteException e) when (e.SqliteErrorCode == 19)
        {
            ModelState.AddModelError(nameof(x.SKU),
            "This SKU already exists.");
            return View(x);
        }
        return RedirectToAction(nameof(Index));
    }
    public async Task<IActionResult> Delete(int id)
    {
        var x = await repo.GetByIdAsync(id);
        return x == null ? NotFound() : View(x);
    }
    [HttpPost, ActionName("Delete"), ValidateAntiForgeryToken]
    public async Task<IActionResult> DeleteConfirmed(int id)
    {
        await repo.DeleteAsync(id);
        TempData["Success"] = "Product deleted successfully.";
        return RedirectToAction(nameof(Index));
    }
}
