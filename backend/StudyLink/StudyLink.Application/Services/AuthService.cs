using StudyLink.Application.DTOs;
using StudyLink.Application.Exceptions;
using StudyLink.Application.Interfaces.Services;
using StudyLink.Domain.Interfaces.Repositories.AuthRepository;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace StudyLink.Application.Services
{
    public class AuthService : IAuthService
    {
        private readonly IUserRepository _userRepository;
        public AuthService(IUserRepository userRepository)
        {
            _userRepository = userRepository;

        }
        public async Task CreateUserAccount(SignUpUsingPasswordDTO dto)
        {
            if (await _userRepository.ExistsByEmailAsync(dto.Email))
            {
                throw new DuplicateEmailException("email already exists");
            }
            if (await _userRepository.ExistsByUsernameAsync(dto.Username))
            {
                throw new DuplicateUsernameException("Username already exists");
            }
            await _userRepository.SaveAsync(dto);
        }
        public async Task<bool> CheckUsername(string username)
        {
            return await _userRepository.ExistsByUsernameAsync(username);
        }
    }
}
