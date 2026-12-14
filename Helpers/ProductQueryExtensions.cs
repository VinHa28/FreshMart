using FreshMart.Data;
using FreshMart.ViewModels.Products;

namespace FreshMart.Helpers
{
    public static class ProductQueryExtensions
    {
        // Chỉ lấy những cột mà thẻ sản phẩm cần
        public static IQueryable<ProductCardViewModel> SelectCard(this IQueryable<Product> query)
        {
            return query.Select(p => new ProductCardViewModel
            {
                ProductId = p.ProductId,
                ProductName = p.ProductName,
                Image = p.Image,
                UnitPrice = p.UnitPrice,
                DiscountPercent = p.DiscountPercent,
                StockQuantity = p.StockQuantity
            });
        }
    }
}