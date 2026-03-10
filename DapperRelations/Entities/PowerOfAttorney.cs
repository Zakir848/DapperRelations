using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace DapperRelations.Entities
{
    public class PowerOfAttorney
    {
        public int Id { get; set; }
        public int OwnerId { get; set; }
        public virtual Owner Owner { get; set; }

        public int CarId { get; set; }
        public virtual Car Cars { get; set; }

        public int AutorizedPersonId { get; set; }
        public virtual AuthorizedPerson AuthorizedPerson { get; set; }

        public bool CanSell { get; set; } = false;

    }
}
