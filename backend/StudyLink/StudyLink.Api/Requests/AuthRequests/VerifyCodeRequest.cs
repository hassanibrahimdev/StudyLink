using System.ComponentModel.DataAnnotations;

namespace StudyLink.Api.Requests.AuthRequests
{
    public class VerifyCodeRequest
    {
        [Required(ErrorMessage = "Email is required")]
        [EmailAddress(ErrorMessage = "Invalid email address")]
        public required string Email { get; set; }

        [Required(ErrorMessage = "Code is required")]
        public required string Code { get; set; }
    }
}
