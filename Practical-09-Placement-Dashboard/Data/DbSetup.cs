using System.Configuration;
using System.Data.SQLite;
using System.IO;
using System.Web.Hosting;
namespace PlacementDashboard.Data
{
    public static class DbSetup
    {
        private const string Schema = @"
        CREATE TABLE IF NOT EXISTS Students (
        StudentId INTEGER PRIMARY KEY AUTOINCREMENT,
        EnrollmentNo TEXT NOT NULL UNIQUE,
        FullName TEXT NOT NULL,
        Department TEXT NOT NULL,
        Cgpa REAL NOT NULL CHECK (Cgpa >= 0 AND Cgpa <= 10),
        Email TEXT,
        Phone TEXT
        );
        CREATE TABLE IF NOT EXISTS Companies (
        CompanyId INTEGER PRIMARY KEY AUTOINCREMENT,
        CompanyName TEXT NOT NULL UNIQUE,
        Sector TEXT,
        Location TEXT
        );
        CREATE TABLE IF NOT EXISTS Placements (
        PlacementId INTEGER PRIMARY KEY AUTOINCREMENT,
        StudentId INTEGER NOT NULL UNIQUE
        REFERENCES Students(StudentId) ON DELETE CASCADE,
        CompanyId INTEGER NOT NULL
        REFERENCES Companies(CompanyId),
        Role TEXT NOT NULL,
        PackageLpa REAL NOT NULL CHECK (PackageLpa > 0),
        PlacementDate TEXT NOT NULL
        );";
        private const string SeedData = @"
        INSERT INTO Students (EnrollmentNo, FullName, Department, Cgpa, Email,
        Phone) VALUES
        ('92400133001','Aarav Patel','Computer Engineering',9.12,'aarav.patel@example.com','9876500001'),
        ('92400133002','Diya Shah','Computer Engineering',8.76,'diya.shah@example.com','9876500002'),
        ('92400133003','Rohan Mehta','Computer Engineering',8.21,'rohan.mehta@example.com','9876500003'),
        ('92400133004','Isha Joshi','Computer Engineering',7.64,'isha.joshi@example.com','9876500004'),
        ('92400133005','Kabir Desai','Information Technology',8.94,'kabir.desai@example.com','9876500005'),
        ('92400133006','Meera Trivedi','Information Technology',8.33,'meera.trivedi@example.com','9876500006'),
        ('92400133007','Neel Vyas','Information Technology',7.91,'neel.vyas@example.com','9876500007'),
        ('92400133008','Pooja Rathod','Information Technology',7.12,'pooja.rathod@example.com','9876500008'),
        ('92400133009','Harsh Zala','Electrical Engineering',8.45,'harsh.zala@example.com','9876500009'),
        ('92400133010','Krisha Bhatt','Electrical Engineering',7.88,'krisha.bhatt@example.com','9876500010'),
        ('92400133011','Yash Solanki','Electrical Engineering',7.35,'yash.solanki@example.com','9876500011'),
        ('92400133012','Nidhi Raval','Mechanical Engineering',8.02,'nidhi.raval@example.com','9876500012'),
        ('92400133013','Jay Parmar','Mechanical Engineering',7.56,'jay.parmar@example.com','9876500013'),
        ('92400133014','Tanvi Dave','Mechanical Engineering',6.98,'tanvi.dave@example.com','9876500014'),
        ('92400133015','Dhruv Kothari','Civil Engineering',7.77,'dhruv.kothari@example.com','9876500015'),
        ('92400133016','Riya Chauhan','Civil Engineering',7.41,'riya.chauhan@example.com','9876500016'),
        ('92400133017','Smit Pandya','Computer Engineering',8.88,'smit.pandya@example.com','9876500017'),
        ('92400133018','Zara Khan','Information Technology',9.05,'zara.khan@example.com','9876500018'),
        ('92400133019','Om Jadeja','Electrical Engineering',7.20,'om.jadeja@example.com','9876500019'),
        ('92400133020','Sneha Kanani','Mechanical Engineering',8.15,'sneha.kanani@example.com','9876500020');
        INSERT INTO Companies (CompanyName, Sector, Location) VALUES
        ('TCS','IT Services','Mumbai'),
        ('Infosys','IT Services','Bengaluru'),
        ('Wipro','IT Services','Pune'),
        ('Larsen and Toubro','Engineering','Mumbai'),
        ('Adani Group','Infrastructure','Ahmedabad'),
        ('Tata Motors','Automotive','Pune'),
        ('Simform','Software Product','Ahmedabad');
        INSERT INTO Placements (StudentId, CompanyId, Role, PackageLpa,
        PlacementDate) VALUES
        (1,7,'Software Engineer',12.00,'2026-08-18'),
        (2,2,'Systems Engineer',6.50,'2026-08-25'),
        (3,1,'Assistant System Engineer',3.60,'2026-09-02'),
        (17,7,'Backend Developer',10.50,'2026-09-10'),
        (5,2,'Power Programmer',9.00,'2026-09-12'),
        (6,1,'Digital Engineer',7.00,'2026-09-15'),
        (18,3,'Project Engineer',6.25,'2026-09-18'),
        (7,3,'Project Engineer',3.50,'2026-09-22'),
        (9,4,'Graduate Engineer Trainee',5.50,'2026-10-01'),
        (10,5,'Electrical Engineer',4.80,'2026-10-05'),
        (12,6,'Design Engineer',5.20,'2026-10-12'),
        (20,6,'Production Engineer',4.60,'2026-10-14'),
        (15,4,'Site Engineer',4.20,'2026-10-20');";
        public static void Initialize()
        {
            Directory.CreateDirectory(HostingEnvironment.MapPath("~/App_Data"));
            string cs =
            ConfigurationManager.ConnectionStrings["PlacementDb"].ConnectionString;
            using (var con = new SQLiteConnection(cs))
            {
                con.Open();
                Execute(con, Schema);
                using (var cmd = new SQLiteCommand("SELECT COUNT( *) FROM Companies",
                con))
                {
                    if (System.Convert.ToInt64(cmd.ExecuteScalar()) == 0)
                    Execute(con, SeedData);
                }
            }
        }
        private static void Execute(SQLiteConnection con, string sql)
        {
            using (var cmd = new SQLiteCommand(sql, con))
            {
                cmd.ExecuteNonQuery();
            }
        }
    }
}
