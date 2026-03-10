using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace DapperRelations.Entities
{
    public class Owner
    {
        public int Id { get; set; }
        public string Fullname { get; set; }
        public int Age { get; set; }

        public ICollection<Car> Cars { get; set; }
        public Owner()
        {
            Cars = new List<Car>();
        }
    }
}
