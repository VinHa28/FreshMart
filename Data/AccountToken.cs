using System;
using System.Collections.Generic;

namespace FreshMart.Data
{
    public partial class AccountToken
    {
        public int TokenId { get; set; }
        public int CustomerId { get; set; }
        public string TokenType { get; set; } = null!;
        public string TokenHash { get; set; } = null!;
        public DateTime ExpiresAt { get; set; }
        public bool IsUsed { get; set; }

        public virtual Customer Customer { get; set; } = null!;
    }
}
