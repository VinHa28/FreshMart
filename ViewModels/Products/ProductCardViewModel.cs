namespace FreshMart.ViewModels.Products
{
    public class ProductCardViewModel
    {
        public int ProductId { get; set; }

        public string ProductName { get; set; } = "";
        public string? Image { get; set; }
        public decimal DiscountPercent { get; set; }
        public int StockQuantity { get; set; }
        public decimal UnitPrice { get; set; }
        public decimal SalePrice => UnitPrice * (100 - DiscountPercent) / 100;
    }
}
