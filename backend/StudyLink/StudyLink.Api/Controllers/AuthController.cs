using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using Org.BouncyCastle.Asn1.Ocsp;
using StudyLink.Api.Requests.AuthRequests;
using StudyLink.Api.Responses.AuthResponses;
using StudyLink.Application.DTOs.AuthDTOs;
using StudyLink.Application.Exceptions;
using StudyLink.Application.Interfaces.Services;
using StudyLink.Domain.Entities;
using StudyLink.Domain.Interfaces.Services;
using System.Security.Cryptography;


namespace StudyLink.Api.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class AuthController : ControllerBase
    {
        private readonly IAuthService _authService;
        private readonly IEmailService _emailService;
        private readonly ITokenService _tokenService;
        private IHttpContextAccessor _httpContextAccessor;
        public AuthController(IAuthService authService, IEmailService emailService, ITokenService tokenService, IHttpContextAccessor accessor)
        {
            _authService = authService;
            _emailService = emailService;
            _tokenService = tokenService;
            _httpContextAccessor = accessor;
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

                User user = await _authService.CreateUserAccount(dto);
                await SendCodeAsync(user.Email);
                return Ok();
            }
            else
            {
                throw new InvalidApiVersionException();
            }

        }

        [HttpPost("{v}/login/local")]
        public async Task<IActionResult> Login([FromRoute] int v, [FromBody] LocalLoginRequest request)
        {
            User? user = await _authService.LocalLogin(request.EmailOrUsername, request.Password);
            if (user.EmailConfirmed == false)
            {
                await SendCodeAsync(user.Email);
                return Ok(new { code = "EMAIL_NOT_VERIFIED", email = user.Email });
            }
            UserResponse userResponse = new UserResponse
            {

                Id = user.Id,
                FirstName = user.FirstName,
                LastName = user.LastName,
                Email = user.Email,
                Role = user.Role,
                Status = user.Status,
                ProfileImageUrl = user.ProfileImageUrl,
                CreatedAt = user.CreatedAt,
                Username = user.Username,
                Bio = user.Bio,
                LastLoginAt = user.LastLoginAt,
            };
            string accessToken = _tokenService.GenerateAccessToken(user);
            string refreshToken = _tokenService.GenerateRefreshToken();
            string? ipAddress = _httpContextAccessor.HttpContext?
                .Connection
                .RemoteIpAddress?
                .ToString();
            string? deviceInfo = _httpContextAccessor.HttpContext?
                .Request
                .Headers["User-Agent"]
                .ToString();

            await _authService.SaveRefreshToken(user.Id, refreshToken, deviceInfo, ipAddress);

            AuthResponse authResponse = new AuthResponse { User = userResponse, AccessToken = accessToken, RefreshToken = refreshToken };
            return Ok(authResponse);
        }

        [HttpPost("{v}/login/google")]
        public async Task<IActionResult> GoogleLogin([FromRoute] int v, [FromBody] GoogleLoginRequest request)
        {
            if (v == 1)
            {
                User user = await _authService.GoogleLogin(request.Code, request.idToken);
                UserResponse userResponse = new UserResponse
                {
                    Id = user.Id,
                    FirstName = user.FirstName,
                    LastName = user.LastName,
                    Email = user.Email,
                    Role = user.Role,
                    Status = user.Status,
                    ProfileImageUrl = user.ProfileImageUrl,
                    CreatedAt = user.CreatedAt,
                    Username = user.Username,
                    Bio = user.Bio,
                    LastLoginAt = user.LastLoginAt,
                };
                string accessToken = _tokenService.GenerateAccessToken(user);
                string refreshToken = _tokenService.GenerateRefreshToken();
                string? ipAddress = _httpContextAccessor.HttpContext?
                    .Connection
                    .RemoteIpAddress?
                    .ToString();
                string? deviceInfo = _httpContextAccessor.HttpContext?
                    .Request
                    .Headers["User-Agent"]
                    .ToString();
                await _authService.SaveRefreshToken(user.Id, refreshToken, deviceInfo, ipAddress);
                AuthResponse authResponse = new AuthResponse { User = userResponse, AccessToken = accessToken, RefreshToken = refreshToken };
                return Ok(authResponse);
            }
            else
            {
                throw new InvalidApiVersionException();
            }
        }
        [HttpPost("{v}/login/github")]
        public async Task<IActionResult> GithubLogin([FromRoute] int v, [FromBody] GithubLoginRequest request)
        {
            if (v == 1)
            {
                Console.WriteLine(request.Platform);
                User user = await _authService.GithubLogin(request.Code, request.Platform);
                UserResponse userResponse = new UserResponse
                {
                    Id = user.Id,
                    FirstName = user.FirstName,
                    LastName = user.LastName,
                    Email = user.Email,
                    Role = user.Role,
                    Status = user.Status,
                    ProfileImageUrl = user.ProfileImageUrl,
                    CreatedAt = user.CreatedAt,
                    Username = user.Username,
                    Bio = user.Bio,
                    LastLoginAt = user.LastLoginAt,
                };
                string accessToken = _tokenService.GenerateAccessToken(user);
                string refreshToken = _tokenService.GenerateRefreshToken();
                string? ipAddress = _httpContextAccessor.HttpContext?
                    .Connection
                    .RemoteIpAddress?
                    .ToString();
                string? deviceInfo = _httpContextAccessor.HttpContext?
                    .Request
                    .Headers["User-Agent"]
                    .ToString();
                await _authService.SaveRefreshToken(user.Id, refreshToken, deviceInfo, ipAddress);
                AuthResponse authResponse = new AuthResponse { User = userResponse, AccessToken = accessToken, RefreshToken = refreshToken };
                return Ok(authResponse);
            }
            else
            {
                throw new InvalidApiVersionException();
            }
        }


        [HttpPost("{v}/send-verify-code")]
        public async Task<IActionResult> SendVerifyCode([FromRoute] string v, [FromBody] SendVerifyCodeRequest request)
        {
            if (v != "1")
            {
                throw new InvalidApiVersionException();
            }
            await SendCodeAsync(request.Email);
            return Ok("Verify Code send successfully");
        }

        [HttpPost("{v}/verify-code")]
        public async Task<IActionResult> VerifyCode([FromRoute] string v, [FromBody] VerifyCodeRequest request)
        {
            if (v != "1")
            {
                throw new InvalidApiVersionException();
            }

            User user = await _authService.HandleVerifyCode(request.Email, request.Code);
            UserResponse userResponse = new UserResponse
            {

                Id = user.Id,
                FirstName = user.FirstName,
                LastName = user.LastName,
                Email = user.Email,
                Role = user.Role,
                Status = user.Status,
                ProfileImageUrl = user.ProfileImageUrl,
                CreatedAt = user.CreatedAt,
                Username = user.Username,
                Bio = user.Bio,
                LastLoginAt = user.LastLoginAt,
            };
            string accessToken = _tokenService.GenerateAccessToken(user);
            string refreshToken = _tokenService.GenerateRefreshToken();
            string? ipAddress = _httpContextAccessor.HttpContext?
                .Connection
                .RemoteIpAddress?
                .ToString();
            string? deviceInfo = _httpContextAccessor.HttpContext?
                .Request
                .Headers["User-Agent"]
                .ToString();

            await _authService.SaveRefreshToken(user.Id, refreshToken, deviceInfo, ipAddress);

            AuthResponse authResponse = new AuthResponse { User = userResponse, AccessToken = accessToken, RefreshToken = refreshToken };
            return Ok(authResponse);

        }

        [HttpPatch("{v}/reset-password")]
        public async Task<IActionResult> ResetPassword(string v, [FromBody] ResetPasswordRequest request)
        {
            await _authService.HandleResetPassword(request.Email, request.Password, request.Code);
            return Ok();
        }

        private async Task SendCodeAsync(string email)
        {
            string code = RandomNumberGenerator.GetInt32(100000, 1000000).ToString();
            await _authService.CreateVerifyCode(code, email);
            await _emailService.SendEmailAsync(email, "Verify Code",
                $"""
                        <h2>Email Verification</h2><p>
                        This verification code will expire after 2 minutes.
                        Please do not share it with anyone.</p>
                        <h1>{code}</h1>
                    """);
        }
    }
}
