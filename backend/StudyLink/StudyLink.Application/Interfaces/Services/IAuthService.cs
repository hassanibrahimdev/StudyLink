using StudyLink.Application.DTOs.AuthDTOs;
using StudyLink.Domain.Entities;

namespace StudyLink.Application.Interfaces.Services
{
    public interface IAuthService
    {
        public Task<User> CreateUserAccount(SignUpUsingPasswordDTO dto);
        public Task CreateVerifyCode(string code, string email);
        public Task<User> LocalLogin(string emailOrUsername, string password);
        public Task<User> GoogleLogin(string? code, string? idToken);
        public Task<User> GithubLogin(string code, string platform);
        Task SaveRefreshToken(Guid userId, string refreshToken, string? deviceInfo, string? ipAddress);
        Task<User> HandleVerifyCode(string email, string code);
        Task HandleResetPassword(string email, string password, string code);
    }
}
