using System.Web.Mvc;
using Practical_11_Smart_Campus_Portal.DAL;
using Practical_11_Smart_Campus_Portal.Models;
namespace Practical_11_Smart_Campus_Portal.Controllers {
    public class ServiceRequestController : Controller {
        private readonly ServiceRequestDAL dal = new ServiceRequestDAL();
        // GET: ServiceRequest
        public ActionResult Index() {
            return View(dal.GetAll());
        }
        // GET: ServiceRequest/Create
        public ActionResult Create() {
            return View();
        }
        // POST: ServiceRequest/Create
        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult Create(ServiceRequest request) {
            if (ModelState.IsValid) {
                dal.Insert(request);
                return RedirectToAction("Index");
            }
            return View(request);
        }
        // GET: ServiceRequest/UpdateStatus/1
        public ActionResult UpdateStatus(int id) {
            ViewBag.RequestId = id;
            return View();
        }
        // POST: ServiceRequest/UpdateStatus
        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult UpdateStatus(int id, string status) {
            dal.UpdateStatus(id, status);
            return RedirectToAction("Index");
        }
    }
}
