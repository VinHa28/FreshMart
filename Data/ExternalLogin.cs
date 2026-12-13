using System;
using System.Collections.Generic;

namespace FreshMart.Data
{
    public partial class ExternalLogin
    {
        public string LoginProvider { get; set; } = null!;
        public string ProviderKey { get; set; } = null!;
        public int CustomerId { get; set; }

        public virtual Customer Customer { get; set; } = null!;
    }
}
