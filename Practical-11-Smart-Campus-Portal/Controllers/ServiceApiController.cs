using System.Web.Http;
using Practical_11_Smart_Campus_Portal.DAL;
using Practical_11_Smart_Campus_Portal.Models;
namespace Practical_11_Smart_Campus_Portal.Controllers {
    public class ServiceApiController : ApiController {
        private readonly ServiceRequestDAL dal = new ServiceRequestDAL();
        // GET: api/ServiceApi
        [HttpGet]
        public IHttpActionResult GetRequests() {
            return Ok(dal.GetAll());
        }
        // POST: api/ServiceApi
        [HttpPost]
        public IHttpActionResult CreateRequest(ServiceRequest request) {
            if (!ModelState.IsValid) {
                return BadRequest(ModelState);
            }
            dal.Insert(request);
            return Ok("Service request created successfully");
        }
        // PUT: api/ServiceApi/UpdateStatus/1
        [HttpPut]
        [Route("api/ServiceApi/UpdateStatus/{id:int}")]
        public IHttpActionResult UpdateStatus(int id, [FromBody] string status) {
            dal.UpdateStatus(id, status);
            return Ok("Status updated successfully");
        }
    }
}
