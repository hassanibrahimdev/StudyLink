using System.ComponentModel.DataAnnotations;

namespace StudyLink.Api.Requests.AuthRequests
{
    public class SendVerifyCodeRequest
    {
        [Required(ErrorMessage = "email is required")]
        [EmailAddress(ErrorMessage = "Invalid email address")]
        public required string Email { get; set; }

    }
}
