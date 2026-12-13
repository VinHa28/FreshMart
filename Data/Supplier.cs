using System;
using System.Collections.Generic;

namespace FreshMart.Data
{
    public partial class Supplier
    {
        public Supplier()
        {
            Products = new HashSet<Product>();
        }

        public int SupplierId { get; set; }
        public string CompanyName { get; set; } = null!;
        public string? Email { get; set; }
        public string? PhoneNumber { get; set; }
        public string? Address { get; set; }
        public string? Logo { get; set; }

        public virtual ICollection<Product> Products { get; set; }
    }
}
