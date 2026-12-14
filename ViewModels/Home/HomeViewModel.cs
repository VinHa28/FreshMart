using FreshMart.Data;

namespace FreshMart.ViewModels.Home
{
    public class HomeViewModel
    {
        public List<Banner> Banners { get; set; } = new();
        public List<Category> Categories { get; set; }  = new();
        public ProductSectionViewModel Featured { get; set; } = new();
        public ProductSectionViewModel Discounted { get; set; } = new();
        public List<Supplier> Suppliers { get; set; } = new();
    }
}
