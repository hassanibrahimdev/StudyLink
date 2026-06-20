using System.ComponentModel.DataAnnotations;

namespace StudyLink.Api.Requests.AuthRequests
{
    public class SignUpUsingPasswordRequest
    {
        [Required(ErrorMessage = "First name is required")]
        [MaxLength(50, ErrorMessage = "First name Length should be less than or equal 50")]
        public required string FirstName { get; set; }
        [Required(ErrorMessage = "Last name is required")]
        [MaxLength(50, ErrorMessage = "Last name Length should be less than or equal 50")]
        public required string LastName { get; set; }
        [Required(ErrorMessage = "Username is required")]
        [MaxLength(20, ErrorMessage = "Username Length should be less than or equal 20")]
        public required string Username { get; set; }
        [Required(ErrorMessage = "Email is required")]
        [EmailAddress(ErrorMessage = "Invalid email Address")]
        [MaxLength(100)]
        public required string Email { get; set; }

        [Required(ErrorMessage = "Password is required")]
        [StringLength(20, MinimumLength = 8, ErrorMessage = "Password length should be between 8 and 20")]
        public required string Password { get; set; }
        [Required(ErrorMessage = "Confirm Password is required")]
        [Compare("Password", ErrorMessage = "Password and confirm password should be the same")]
        public required string ConfirmPassword { get; set; }


    }
}
