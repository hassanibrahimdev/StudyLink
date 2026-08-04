using System.ComponentModel.DataAnnotations;

namespace StudyLink.Api.Requests.ClassRequests
{
    public class JoinClassResquest
    {
        [Required(ErrorMessage = "Code is required")]
        public required string Code { get; set; }
    }
}
