using System;
using System.Collections.Generic;

namespace FreshMart.Data
{
    public partial class Banner
    {
        public int BannerId { get; set; }
        public string Title { get; set; } = null!;
        public string Image { get; set; } = null!;
        public string? LinkUrl { get; set; }
        public int DisplayOrder { get; set; }
        public bool? IsVisible { get; set; }
    }
}
