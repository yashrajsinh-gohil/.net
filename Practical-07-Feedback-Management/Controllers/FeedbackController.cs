using Microsoft.AspNetCore.Mvc;
using FeedbackManagement.Models;
using System.Collections.Generic;
namespace FeedbackManagement.Controllers
{
    public class FeedbackController : Controller
    {
        private static List<Feedback> feedbackList = new List<Feedback>();
        [HttpGet]
        public IActionResult Create()
        {
            return View(new Feedback());
        }
        [HttpPost]
        [ValidateAntiForgeryToken]
        public IActionResult Create(Feedback feedback)
        {
            if (ModelState.IsValid)
            {
                feedbackList.Add(feedback);
                return RedirectToAction("Index");
            }
            return View(feedback);
        }
        public IActionResult Index()
        {
            return View(feedbackList);
        }
    }
}
