using Microsoft.AspNetCore.Mvc.Rendering;

namespace FreshMart.ViewModels.Products
{
    public class ProductViewModel
    {
        public ProductFilter Filter { get; set; } = new();
        public List<ProductCardViewModel> Products { get; set; } = new();
        public List<SelectListItem> Categories { get; set; } = new();
        public List<SelectListItem> Suppliers { get; set; } = new();
        public int TotalItems { get; set; }
        public int TotalPages { get; set; }
    }
}
