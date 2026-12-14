using FreshMart.Data;
using FreshMart.Models;
using FreshMart.ViewModels.Home;
using FreshMart.ViewModels.Products;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using System.Diagnostics;

namespace FreshMart.Controllers
{
    public class HomeController : Controller
    {
        private const int MaxProducts = 8;
        private readonly FreshMartContext _context;
        public HomeController(FreshMartContext context) => _context = context;

        public async Task<IActionResult> Index()
        {
            var activeProducts = _context.Products.Where(p => p.IsActive == true);
            var model = new HomeViewModel
            {
                Banners = await _context.Banners
                .Where(b => b.IsVisible == true).OrderBy(b => b.DisplayOrder).ToListAsync(),
                Categories = await _context.Categories.OrderBy(c => c.CategoryName).ToListAsync(),
                Featured = new ProductSectionViewModel
                {
                    Id = "featured-products",
                    Title = "Sản phẩm đặc biệt",
                    Products = await ToCardsAsync(activeProducts
                        .Where(p => p.IsFeatured)
                        .OrderByDescending(p => p.CreatedAt))
                },
                Discounted = new ProductSectionViewModel
                {
                    Id = "featured-products",
                    Title = "Sản phẩm đặc biệt",
                    Products = await ToCardsAsync(activeProducts
                        .Where(p => p.DiscountPercent > 0)
                        .OrderByDescending(p => p.DiscountPercent))
                },
                Suppliers = await _context.Suppliers.OrderBy(s => s.CompanyName).ToListAsync()
            };
            return View(model);
        }

        private static Task<List<ProductCardViewModel>> ToCardsAsync(IQueryable<Product> query)
        {
            return query.Take(MaxProducts).Select(p => new ProductCardViewModel
            {
                ProductId = p.ProductId,
                ProductName = p.ProductName,
                Image = p.Image,
                UnitPrice = p.UnitPrice,
                DiscountPercent = p.DiscountPercent,
                StockQuantity = p.StockQuantity,
            }).ToListAsync();
        }

        public IActionResult Privacy()
        {
            return View();
        }

        [ResponseCache(Duration = 0, Location = ResponseCacheLocation.None, NoStore = true)]
        public IActionResult Error()
        {
            return View(new ErrorViewModel { RequestId = Activity.Current?.Id ?? HttpContext.TraceIdentifier });
        }

    }
}
