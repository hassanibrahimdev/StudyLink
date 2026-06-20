using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using StudyLink.Api.Requests.AuthRequests;
using StudyLink.Api.Responses.AuthResponses;
using StudyLink.Application.DTOs;
using StudyLink.Application.Exceptions;
using StudyLink.Application.Interfaces.Services;

namespace StudyLink.Api.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class AuthController : ControllerBase
    {
        private readonly IAuthService _authService;
        public AuthController(IAuthService authService)
        {
            _authService = authService;
        }

        [HttpPost("{v}/sign-up/local")]
        public async Task<IActionResult> SignUp([FromRoute] int v, [FromBody] SignUpUsingPasswordRequest request)
        {
            if (v == 1)
            {
                var dto = new SignUpUsingPasswordDTO
                {
                    ConfirmPassword = request.ConfirmPassword,
                    Email = request.Email,
                    FirstName = request.FirstName,
                    LastName = request.LastName,
                    Password = request.Password,
                    Username = request.Username
                };
                await _authService.CreateUserAccount(dto);
                return Ok();
            }
            else
            {
                throw new InvalidApiVersionException("Invalid api Version");
            }
           
        }
        [HttpGet("{v}/check-username/{username}")]
        public async Task<IActionResult> CheckUsername([FromRoute] int v, [FromRoute] string username)
        {
            if (v == 1)
            {
                bool isUsed = await _authService.CheckUsername(username);
                return Ok(new UsernameAvailabilityResponse
                {
                    IsUsed = isUsed,
                });
            }
            else
            {
                throw new InvalidApiVersionException("Invalid api version");
            }
           
        }
        [HttpPost("{v}/send-code/")]
        public async Task<IActionResult> SendCode([FromRoute] int v, [FromBody] string email)
        {
            return Ok();
        }

    }
}
