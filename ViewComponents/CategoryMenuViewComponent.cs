using FreshMart.Data;
using FreshMart.ViewModels.Categories;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;

namespace FreshMart.ViewComponents
{
    public class CategoryMenuViewComponent : ViewComponent
    {
        private readonly FreshMartContext _context;
        public CategoryMenuViewComponent(FreshMartContext context) => _context = context;

        public async Task<IViewComponentResult> InvokeAsync()
        {
            var items = await _context.Categories
            .OrderBy(c => c.CategoryName)
            .Select(c => new CategoryMenuItem
            {
                CategoryId = c.CategoryId,
                CategoryName = c.CategoryName,
                ProductCount = c.Products.Count(p => p.IsActive == true)
            })
            .ToListAsync();


            return View(items);
        }

    }
}
