using BCrypt.Net;
using StudyLink.Application.DTOs.AuthDTOs;
using StudyLink.Application.Exceptions;
using StudyLink.Application.Exceptions.VerifyCode;
using StudyLink.Application.Interfaces.Services;
using StudyLink.Domain.Entities;
using StudyLink.Domain.Enums;
using StudyLink.Domain.Interfaces.Repositories.AuthRepository;

namespace StudyLink.Application.Services
{
    public class AuthService : IAuthService
    {
        private readonly IUserRepository _userRepository;
        private readonly IVerifyEmailRepository _verifyEmailRepository;
        private readonly IUserSessionRepository _userSessionRepository;
        public AuthService(IUserRepository userRepository, IVerifyEmailRepository verifyEmailRepository, IUserSessionRepository userSessionRepository)
        {
            _userRepository = userRepository;
            _verifyEmailRepository = verifyEmailRepository;
            _userSessionRepository = userSessionRepository;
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
