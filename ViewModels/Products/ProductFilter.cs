namespace FreshMart.ViewModels.Products
{
    public class ProductFilter
    {
        public int? CategoryId { get; set; }
        public int? SupplierId { get; set; }
        public string? Q {  get; set; }
        public string? Sort { get; set; }
        public int Page {  get; set; } = 1;


        public Dictionary<string, string> ToRouteData(int page)
        {
            var data = new Dictionary<string, string>();
            if (CategoryId != null) data["categoryId"] = CategoryId.Value.ToString();
            if (SupplierId != null) data["supplierId"] = SupplierId.Value.ToString();
            if (!string.IsNullOrWhiteSpace(Q)) data["q"] = Q;
            if (!string.IsNullOrEmpty(Sort)) data["sort"] = Sort;
            data["page"] = page.ToString();
            return data;
        }
    }
}
