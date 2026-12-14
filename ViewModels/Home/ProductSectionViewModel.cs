using FreshMart.ViewModels.Products;

namespace FreshMart.ViewModels.Home
{
    public class ProductSectionViewModel
    {
        public string Id { get; set; }
        public string Title { get; set; }
        public List<ProductCardViewModel> Products { get; set; }
    }
}
