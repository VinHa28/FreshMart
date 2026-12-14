using FreshMart.Data;
using FreshMart.Helpers;
using FreshMart.ViewModels.Products;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.Rendering;
using Microsoft.EntityFrameworkCore;

namespace FreshMart.Controllers
{
    public class ProductsController : Controller
    {
        private const int PageSize = 9;
        private readonly FreshMartContext _context;

        public ProductsController(FreshMartContext context) => _context = context;
        
        // GET /Products
        public async Task<IActionResult> Index(ProductFilter filter)
        {
            var query = ApplyFilter(filter);

            var totalItems = await query.CountAsync();
            var totalPages = (int)Math.Ceiling(totalItems / (double)PageSize);
            // Ép số trang về khoảng hợp lệ (?page=-5 hoặc ?page=999)
            filter.Page = Math.Clamp(filter.Page, 1, Math.Max(totalPages, 1));

            var model = new ProductViewModel
            {
                Filter = filter,
                TotalItems = totalItems,
                TotalPages = totalPages,
                Products = await GetPageAsync(query, filter),
                Categories = await _context.Categories
                    .OrderBy(c => c.CategoryName)
                    .Select(c => new SelectListItem(c.CategoryName, c.CategoryId.ToString()))
                    .ToListAsync(),
                Suppliers = await _context.Suppliers
                    .OrderBy(s => s.CompanyName)
                    .Select(s => new SelectListItem(s.CompanyName, s.SupplierId.ToString()))
                    .ToListAsync()
            };

            return View(model);
        }

        // GET /Products/LoadMore : chỉ trả về các thẻ sản phẩm cho AJAX
        public async Task<IActionResult> LoadMore(ProductFilter filter)
        {
            filter.Page = Math.Max(filter.Page, 1);
            var products = await GetPageAsync(ApplyFilter(filter), filter);
            return PartialView("_ProductGridItems", products);
        }
        private IQueryable<Product> ApplyFilter(ProductFilter filter)
        {
            var query = _context.Products.Where(p => p.IsActive == true);

            if (filter.CategoryId != null)
            {
                query = query.Where(p => p.CategoryId == filter.CategoryId);
            }

            if (filter.SupplierId != null)
                query = query.Where(p => p.SupplierId == filter.SupplierId);
            if (!string.IsNullOrWhiteSpace(filter.Q))
            {
                var keyword = filter.Q.Trim();
                // CI_AI: không phân biệt hoa thường và dấu ("ca rot" tìm được "Cà rốt")
                query = query.Where(p => EF.Functions
                    .Collate(p.ProductName, "Latin1_General_CI_AI")
                    .Contains(keyword));
            }
            return query;
        }

        private static Task<List<ProductCardViewModel>> GetPageAsync(IQueryable<Product> query, ProductFilter filter)
        {
            var sorted = filter.Sort switch
            {

                "price_asc" => query.OrderBy(p => p.UnitPrice * (100 - p.DiscountPercent)),
                "price_desc" => query.OrderByDescending(p => p.UnitPrice * (100 - p.DiscountPercent)),
                "views" => query.OrderByDescending(p => p.ViewCount),
                _ => query.OrderByDescending(p => p.CreatedAt)
            };

            var skip = (int)Math.Min((filter.Page - 1L) * PageSize, int.MaxValue);

            return sorted.ThenByDescending(p => p.ProductId)
                .Skip(skip)
                .Take(PageSize)
                .SelectCard()
                .ToListAsync();
        }

    }
}
