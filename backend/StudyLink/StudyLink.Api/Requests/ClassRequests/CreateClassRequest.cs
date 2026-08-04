using System.ComponentModel.DataAnnotations;

namespace StudyLink.Api.Requests.ClassRequests
{
    public class CreateClassRequest
    {
        [Required(ErrorMessage ="Name is required")]
        [StringLength(100, ErrorMessage = "Description is too long")]
        public required string Name { get; set; }
        [StringLength(500, ErrorMessage = "Description is too long")]
        public  string? Description { get; set; }
        [Required(ErrorMessage ="Privacy setting is required")]
        public required bool IsPrivate { get; set; }
    }
}
