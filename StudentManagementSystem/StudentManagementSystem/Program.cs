using System;

namespace StudentManagementSystem
{
    class Program
    {
        static void Main()
        {
            string studentName;
            string studentNo;
            string parentNo;
            string address;
            string branch;
            double grades;
            double scholarship = 0;
            double scholarshipAmount;
            double finalFees;
            int fees = 75000;

            Console.Write("Enter Student Name: ");
            studentName = Console.ReadLine();

            Console.Write("Enter Student Number: ");
            studentNo = Console.ReadLine();

            Console.Write("Enter Parent Number:  ");
            parentNo = Console.ReadLine();

            Console.Write("Enter Address: ");
            address = Console.ReadLine();

            Console.Write("Enter Branch: ");
            branch = Console.ReadLine();

            Console.Write("Enter Grades (%): ");
            grades = Convert.ToDouble(Console.ReadLine());

            if (grades >= 40)
            {
                if (grades >= 90)
                {
                    scholarship = 100;
                }
                else if (grades >= 80)
                {
                    scholarship = 75;
                }
                else if (grades >= 70)
                {
                    scholarship = 50;
                }
                else if (grades >= 60)
                {
                    scholarship = 25;
                }
                else
                {
                    scholarship = 0;
                }

                scholarshipAmount = (fees * scholarship) / 100;
                finalFees = fees - scholarshipAmount;
                Console.WriteLine();
                Console.WriteLine("-------------------------------------");
                Console.WriteLine("----- Student Admission Details -----");
                Console.WriteLine("-------------------------------------");
                Console.WriteLine("Student Name      : " + studentName);
                Console.WriteLine("Student Number    : " + studentNo);
                Console.WriteLine("Parent Number     : " + parentNo);
                Console.WriteLine("Address           : " + address);
                Console.WriteLine("Branch            : " + branch);
                Console.WriteLine("Grades            : " + grades + "%");
                Console.WriteLine("Scholarship       : " + scholarship + "%");
                Console.WriteLine("Total Fees        : " + fees);
                Console.WriteLine("Scholarship Amount: " + scholarshipAmount);
                Console.WriteLine("Final Fees        : " + finalFees);
            }
            else
            {
                Console.WriteLine();
                Console.WriteLine("Not Eligible for Admission");
            }
        }
    }
}