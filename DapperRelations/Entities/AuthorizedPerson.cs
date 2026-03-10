using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace DapperRelations.Entities
{
    public class AuthorizedPerson
    {
        public int Id { get; set; }
        public string Fullname { get; set; }
        public int Age { get; set; }

        public ICollection<PowerOfAttorney> PowerOfAttorneys { get; set; }

        public AuthorizedPerson()
        {
            PowerOfAttorneys = new List<PowerOfAttorney>();
        }
    }
}
