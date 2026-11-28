using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using Practical_11_Smart_Campus_Portal.Models;
namespace Practical_11_Smart_Campus_Portal.DAL {
    public class ServiceRequestDAL {
        private readonly string connStr =
        ConfigurationManager.ConnectionStrings["SmartCampusConn"].ConnectionString;
        public List<ServiceRequest> GetAll() {
            var list = new List<ServiceRequest>();
            using (SqlConnection con = new SqlConnection(connStr)) {
                string query = "SELECT RequestId, StudentName, Department, ServiceType, Description, Priority, Status, RequestDate FROM ServiceRequests ORDER BY RequestId";
                SqlCommand cmd = new SqlCommand(query, con);
                con.Open();
                using (SqlDataReader rdr = cmd.ExecuteReader()) {
                    while (rdr.Read()) {
                        list.Add(new ServiceRequest {
                            RequestId = Convert.ToInt32(rdr["RequestId"]),
                            StudentName = rdr["StudentName"].ToString(),
                            Department = rdr["Department"].ToString(),
                            ServiceType = rdr["ServiceType"].ToString(),
                            Description = rdr["Description"].ToString(),
                            Priority = rdr["Priority"].ToString(),
                            Status = rdr["Status"].ToString(),
                            RequestDate = Convert.ToDateTime(rdr["RequestDate"])
                        });
                    }
                }
            }
            return list;
        }
        public void Insert(ServiceRequest request) {
            using (SqlConnection con = new SqlConnection(connStr)) {
                string query = @"INSERT INTO ServiceRequests (StudentName, Department,
                ServiceType, Description, Priority, Status, RequestDate)
                VALUES (@StudentName, @Department, @ServiceType,
                @Description, @Priority, 'Pending', GETDATE())";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@StudentName", request.StudentName);
                cmd.Parameters.AddWithValue("@Department", request.Department);
                cmd.Parameters.AddWithValue("@ServiceType", request.ServiceType);
                cmd.Parameters.AddWithValue("@Description", request.Description);
                cmd.Parameters.AddWithValue("@Priority", request.Priority ?? "Medium");
                con.Open();
                cmd.ExecuteNonQuery();
            }
        }
        public void UpdateStatus(int id, string status) {
            using (SqlConnection con = new SqlConnection(connStr)) {
                string query = "UPDATE ServiceRequests SET Status = @Status WHERE RequestId = @Id";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Status", status);
                cmd.Parameters.AddWithValue("@Id", id);
                con.Open();
                cmd.ExecuteNonQuery();
            }
        }
    }
}
