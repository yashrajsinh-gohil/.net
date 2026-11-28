using System.ComponentModel.DataAnnotations;
namespace InventoryManagementADO.Models;
public class InventoryItem
{
    public int Id { get; set; }
    [Required, StringLength(100)]
    [Display(Name = "Product Name")]
    public string ProductName { get; set; } = "";
    [Required, StringLength(50)]
    [Display(Name = "SKU / Product Code")]
    public string SKU { get; set; } = "";
    [Required, StringLength(60)]
    public string Category { get; set; } = "";
    [Range(0, 1000000)]
    public int Quantity { get; set; }
    [Range(typeof(decimal), "0.01", "99999999")]
    [Display(Name = "Unit Price")]
    public decimal UnitPrice { get; set; }
    [StringLength(100)]
    public string? Supplier { get; set; }
    public DateTime CreatedAt { get; set; }
}
