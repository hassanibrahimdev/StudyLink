using BCrypt.Net;
using Google.Apis.Auth;
using Google.Apis.Auth.OAuth2.Responses;
using Microsoft.Extensions.Configuration;
using Newtonsoft.Json;
using StudyLink.Application.DTOs.AuthDTOs;
using StudyLink.Application.Exceptions;
using StudyLink.Application.Exceptions.VerifyCode;
using StudyLink.Application.Interfaces.Services;
using StudyLink.Domain.Entities;
using StudyLink.Domain.Enums;
using StudyLink.Domain.Interfaces.Repositories.AuthRepository;
using System.Net.Http.Headers;
using System.Text.Json;

namespace StudyLink.Application.Services
{
    public class AuthService : IAuthService
    {
        private readonly IUserRepository _userRepository;
        private readonly IVerifyEmailRepository _verifyEmailRepository;
        private readonly IUserSessionRepository _userSessionRepository;
        private readonly IConfiguration _configuration;
        private readonly HttpClient _httpClient;
        private readonly IGoogleService _googleService;
        private readonly IGithubService _githubService;
        public AuthService(IUserRepository userRepository, IVerifyEmailRepository verifyEmailRepository, IUserSessionRepository userSessionRepository, IConfiguration configuration, HttpClient httpClient, IGoogleService googleService, IGithubService githubService)
        {
            _userRepository = userRepository;
            _verifyEmailRepository = verifyEmailRepository;
            _userSessionRepository = userSessionRepository;
            _configuration = configuration;
            _httpClient = httpClient;
            _googleService = googleService;
            _githubService = githubService;
        }
        public async Task<User> CreateUserAccount(SignUpUsingPasswordDTO dto)
        {
            if (await _userRepository.ExistsByEmailAsync(dto.Email))
            {
                throw new DuplicateEmailException();
            }
            if (await _userRepository.ExistsByUsernameAsync(dto.Username))
            {
                throw new DuplicateUsernameException();
            }
            return await _userRepository.SaveAsync(dto);
        }

        public async Task CreateVerifyCode(string code, String email)
        {
            User? user = await _userRepository.GetByEmail(email);

            await _verifyEmailRepository.CreateAsync(code: code, userId: user.Id);
        }



        public async Task<User> LocalLogin(string emailOrUsername, string password)
        {
            User? user;
            if (emailOrUsername.Contains("@"))
            {
                user = await _userRepository.GetByEmail(emailOrUsername);
                if (user == null || string.IsNullOrWhiteSpace(user.Password))
                {
                    throw new InvalidCredentialsException();
                }

            }
            else
            {
                user = await _userRepository.GetByUsername(emailOrUsername);
                if (user == null || string.IsNullOrWhiteSpace(user.Password))
                {
                    throw new InvalidCredentialsException();
                }
            }

            Console.WriteLine(user);
            if (!BCrypt.Net.BCrypt.Verify(password, user.Password))
            {
                throw new InvalidCredentialsException();
            }
            if (user.Status == UserStatus.Suspended)
            {
                throw new UserSuspendedException();
            }
            if (user.Status == UserStatus.Restricted)
            {
                throw new UserRestrictedException();
            }
            user.LastLoginAt = DateTime.UtcNow;
            await _userRepository.UpdateAsync(user);
            return user;
        }

        public async Task<User> GoogleLogin(string? code, string? idToken)
        {
            string iToken = idToken;
            TokenResponse tokenResponse;
            if (code != null)
            {
                tokenResponse = await _googleService.ExchangeCode(code);
                iToken = tokenResponse.IdToken;

            }
            var payload = await _googleService.ValidateGoogleToken(iToken);

            string googleId = payload.Subject;
            string email = payload.Email;
            string firstName = payload.GivenName;
            string lastName = payload.FamilyName;
            bool emailVerified = payload.EmailVerified;
            if (!emailVerified)
            {
                throw new EmailNotVerifiedByGoogleException();
            }
            User? user = await _userRepository.GetByEmail(email);
            if (user == null)
            {
                string username;
                do
                {
                    var parts = new[] { firstName, lastName }
                        .Where(s => !string.IsNullOrWhiteSpace(s))
                        .Select(s => s!.ToLower());

                    username = $"{string.Join(".", parts)}{Random.Shared.Next(1000, 9999)}";
                } while (await _userRepository.ExistsByUsernameAsync(username));
                SignUpUsingGoogleDTO dto = new SignUpUsingGoogleDTO
                {
                    Email = email,
                    FirstName = firstName ?? "",
                    LastName = lastName ?? "",
                    ProviderId = googleId,
                    EmailVerified = emailVerified,
                    Username = username
                };
                user = await _userRepository.SaveAsync(dto);
            }
            else
            {
                if (user.Provider != AuthProvider.Google || user.ProviderId != googleId)
                {
                    throw new InvalidGoogleLoginException();
                }
            }
            if (user.Status == UserStatus.Suspended)
            {
                throw new UserSuspendedException();
            }
            if (user.Status == UserStatus.Restricted)
            {
                throw new UserRestrictedException();
            }
            user.LastLoginAt = DateTime.UtcNow;
            await _userRepository.UpdateAsync(user);
            return user;
        }

        public async Task<User> GithubLogin(string code, string platform)

        {
            string? accessToken = await _githubService.GetAccessTokenAsync(code, platform);
            if (accessToken == null)
            {
                throw new InvalidGithubLoginException();
            }

            var (name, username, githubId) = await _githubService.GetUserInfoAsync(accessToken);

            string? email = await _githubService.GetEmailAsync(accessToken);

            User? user = await _userRepository.GetByEmail(email ?? "");
            var parts = (name ?? "").Split(" ", StringSplitOptions.RemoveEmptyEntries);

            string firstName = parts.Length > 0 ? parts[0] : "";
            string lastName = parts.Length > 1 ? string.Join(" ", parts.Skip(1)) : "";
            if (user == null)
            {
                SignUpUsingGithubDTO dto = new SignUpUsingGithubDTO
                {
                    Email = email ?? "",
                    FirstName = firstName ?? "",
                    LastName = lastName ?? "",
                    ProviderId = githubId.ToString(),
                    EmailVerified = true,
                    Username = username
                };
                user = await _userRepository.SaveAsync(dto);
            }
            else
            {
                if (user.Provider != AuthProvider.Github || user.ProviderId != githubId.ToString())
                {
                    throw new InvalidGithubLoginException();
                }
                user.LastLoginAt = DateTime.UtcNow;
                await _userRepository.UpdateAsync(user);
            }

            if (user.Status == UserStatus.Suspended)
            {
                throw new UserSuspendedException();
            }
            if (user.Status == UserStatus.Restricted)
            {
                throw new UserRestrictedException();
            }

            return user;
        }
        public async Task SaveRefreshToken(Guid userId, string refreshToken, string? deviceInfo, string? ipAddress)
        {
            await _userSessionRepository.SaveAsync(userId, refreshToken, deviceInfo, ipAddress);
        }

        public async Task<User> HandleVerifyCode(string email, string code)
        {
            User? user = await _userRepository.GetByEmail(email);
            if (user == null || user.IsDeleted == true)
            {
                throw new UserNotFoundException();
            }
            VerifyEmail? verifyEmail = await _verifyEmailRepository.GetAsync(user.Id);
            if (verifyEmail == null)
            {
                throw new InvalidVerificationCodeException();
            }


            if (user.EmailConfirmed == true)
            {
                throw new EmailAlreadyVerifiedException();
            }
            if (verifyEmail.IsUsed == true)
            {
                throw new VerificationCodeUsedException();
            }
            if (verifyEmail.ExpiredAt <= DateTime.UtcNow)
            {
                throw new VerificationCodeExpiredException();
            }
            if (!BCrypt.Net.BCrypt.Verify(code, verifyEmail.Code))
            {
                throw new InvalidVerificationCodeException();
            }
            user.EmailConfirmed = true;
            await _userRepository.UpdateAsync(user);
            verifyEmail.IsUsed = true;
            await _verifyEmailRepository.UpdateAsync(verifyEmail);
            return user;
        }
        public async Task HandleResetPassword(string email, string password, string code)
        {
            User? user = await _userRepository.GetByEmail(email);
            if (user == null || user.IsDeleted == true)
            {
                throw new UserNotFoundException();
            }
            VerifyEmail? verifyEmail = await _verifyEmailRepository.GetAsync(user.Id);
            if (verifyEmail == null)
            {
                throw new InvalidVerificationCodeException();
            }
            if (verifyEmail.IsUsed == true)
            {
                throw new VerificationCodeUsedException();
            }
            if (verifyEmail.ExpiredAt <= DateTime.UtcNow)
            {
                throw new VerificationCodeExpiredException();
            }
            if (!BCrypt.Net.BCrypt.Verify(code, verifyEmail.Code))
            {
                throw new InvalidVerificationCodeException();
            }

            verifyEmail.IsUsed = true;
            await _verifyEmailRepository.UpdateAsync(verifyEmail);
            user.Password = BCrypt.Net.BCrypt.HashPassword(password);
            await _userRepository.UpdateAsync(user);
        }

    }



}
