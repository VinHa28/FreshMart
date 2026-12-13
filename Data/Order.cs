using System;
using System.Collections.Generic;

namespace FreshMart.Data
{
    public partial class Order
    {
        public Order()
        {
            OrderDetails = new HashSet<OrderDetail>();
        }

        public int OrderId { get; set; }
        public int CustomerId { get; set; }
        public DateTime OrderDate { get; set; }
        public DateTime? DeliveryDate { get; set; }
        public string ReceiverName { get; set; } = null!;
        public string ShippingAddress { get; set; } = null!;
        public string ReceiverPhone { get; set; } = null!;
        public decimal ShippingFee { get; set; }
        public string PaymentMethod { get; set; } = null!;
        public bool IsPaid { get; set; }
        public string? TransactionId { get; set; }
        public int StatusId { get; set; }
        public int? EmployeeId { get; set; }
        public string? Note { get; set; }

        public virtual Customer Customer { get; set; } = null!;
        public virtual Employee? Employee { get; set; }
        public virtual OrderStatus Status { get; set; } = null!;
        public virtual ICollection<OrderDetail> OrderDetails { get; set; }
    }
}
