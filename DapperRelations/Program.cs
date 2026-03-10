using Dapper;
using DapperRelations.Entities;
using Microsoft.Data.SqlClient;
using System.Text;

namespace DapperRelations
{
    internal class Program
    {
        static string ConnectionString = @"Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=CarDb;Trusted_Connection=True";
        static void Main(string[] args)
        {
            using (var connection = new SqlConnection(ConnectionString))
            {
                var sql = @"
                SELECT 
                       C.Id, C.Vendor, C.Model, C.Year, C.Engine, 
                       C.OwnerId, O.Fullname
                FROM Owners AS O
                    INNER JOIN  Cars AS C
                    ON C.OwnerId = O.Id                       
                ";

                var cars = connection.Query<Car, Owner, Car>(sql,
                    (c, o) =>
                    {
                        c.Owner = o;
                        return c;
                    }, splitOn: "OwnerId");

                int index = 0;
                foreach (var item in cars)
                {
                    Console.WriteLine($"ID: {++index}");
                    Console.WriteLine($"Vendor: {item.Vendor}");
                    Console.WriteLine($"Model: {item.Model}");
                    Console.WriteLine($"Year: {item.Year}");
                    Console.WriteLine($"Engine: {item.Engine}");
                    Console.WriteLine($"Owner: {item?.Owner?.Fullname}");
                    Console.WriteLine();
                }
            }

            using (var connection = new SqlConnection(ConnectionString))
            {
                var sql = @"
                SELECT 
                      POA.Id,POA.CarId, POA.OwnerId, POA.AutorizedPersonId, 
                      C.Id, C.Vendor, C.[Model], C.[Year], C.Engine, C.OwnerId,
                      AP.Id,AP.Fullname,
                      O.Id,O.Fullname
                      FROM PowerOfAttorneys AS POA
                          INNER JOIN  Cars AS C
                          ON C.Id = POA.CarId  
                              INNER JOIN AuthorizedPersons AS AP
                              ON AP.Id = POA.AutorizedPersonId
	                			  INNER JOIN Owners AS O
	                			  ON O.Id = POA.OwnerId
                ";

                var powerOfAttorneys = connection.Query<PowerOfAttorney, Car, Owner, AuthorizedPerson, PowerOfAttorney>(sql,
                    (poa, c, o, ap) =>
                    {
                        poa.Cars = c;
                        poa.Owner = o;
                        poa.AuthorizedPerson = ap;
                        return poa;
                    }, splitOn: "Id,Id,Id");
            }
        }
    }
}
