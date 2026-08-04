using System.ComponentModel.DataAnnotations;

namespace StudyLink.Api.Requests.ClassRequests
{
    public class CreateContentCategoryRequest
    {
        [Required(ErrorMessage = "Name is required.")]
        public string Name { get; set; }
        public string Description { get; set; }
    }
}
