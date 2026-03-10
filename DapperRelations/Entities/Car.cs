using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace DapperRelations.Entities
{
    public class Car
    {
        public int Id { get; set; }
        public string Vendor { get; set; }
        public string Model { get; set; }
        public int Year { get; set; }
        public float Engine { get; set; }

        public int OwnerId { get; set; }
        public virtual Owner Owner { get; set; }

        public ICollection<PowerOfAttorney> PowerOfAttorneys { get; set; }

        public Car()
        {
            PowerOfAttorneys = new List<PowerOfAttorney>();
        }
    }
}
