using Microsoft.EntityFrameworkCore;

namespace ShopApp
{
    public class Product
    {
        public int Id { get; set; }

        public string Name { get; set; }

        public int Price { get; set; }

        public int OrderId { get; set; }

        public Order Order { get; set; }
    }

    public class Order
    {
        public int Id { get; set; }

        public string CustomerName { get; set; }
    }

    public class ShopContext : DbContext
    {
        public DbSet<Product> Products { get; set; }

        public DbSet<Order> Orders { get; set; }

        protected override void OnConfiguring
        (DbContextOptionsBuilder optionsBuilder)
        {
            optionsBuilder.UseSqlServer("Server=.;Database=Shop;Trusted_Connection=True;TrustServerCertificate=True");

            optionsBuilder.LogTo(Console.WriteLine);
        }
    }

    public class OrderService
    {
        ShopContext db = new ShopContext();

        public void AddOrder()
        {
            Order order = new Order();

            Console.WriteLine("Customer name:");
            order.CustomerName = Console.ReadLine();

            db.Orders.Add(order);

            db.SaveChanges();

            Console.WriteLine("Order added");
        }

        public void ShowOrders()
        {
            var orders = db.Orders.ToList();

            foreach (var order in orders)
            {
                Console.WriteLine(
                    order.Id + " " +
                    order.CustomerName
                );
            }
        }

        public void DeleteOrder()
        {
            Console.WriteLine("Order id:");

            int id = Convert.ToInt32(Console.ReadLine());

            Order order = db.Orders.Find(id);

            if (order != null)
            {
                db.Orders.Remove(order);

                db.SaveChanges();

                Console.WriteLine("Deleted");
            }
            else
            {
                Console.WriteLine("Not found");
            }
        }
    }

    internal class Program
    {
        static void Main(string[] args)
        {
            using (ShopContext db = new ShopContext())
            {
                if (db.Products.Count() == 0)
                {
                    db.Products.Add(
                        new Product
                        {
                            Name = "Phone",
                            Price = 500
                        });

                    db.Products.Add(
                        new Product
                        {
                            Name = "Laptop",
                            Price = 1200
                        });

                    db.Products.Add(
                        new Product
                        {
                            Name = "Mouse",
                            Price = 50
                        });

                    db.SaveChanges();
                }
            }

            OrderService service =
                new OrderService();

            while (true)
            {
                Console.WriteLine("\n1 Add order");
                Console.WriteLine("2 Show orders");
                Console.WriteLine("3 Delete order");
                Console.WriteLine("0 Exit");

                string c = Console.ReadLine();

                if (c == "1")
                {
                    service.AddOrder();
                }

                else if (c == "2")
                {
                    service.ShowOrders();
                }

                else if (c == "3")
                {
                    service.DeleteOrder();
                }

                else if (c == "0")
                {
                    break;
                }
            }
        }
    }
}