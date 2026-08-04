using StudyLink.Application.DTOs.AuthDTOs;
using StudyLink.Domain.Entities;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace StudyLink.Domain.Interfaces.Repositories.AuthRepository
{
    public interface IUserRepository
    {
        public Task<User> SaveAsync(SignUpUsingPasswordDTO dto);
        public Task<User> SaveAsync(SignUpUsingGoogleDTO dto);
        public Task<User> SaveAsync(SignUpUsingGithubDTO dto);
        public Task<bool> ExistsByEmailAsync(string email);
        public Task<bool> ExistsByUsernameAsync(string username);
        public Task<User?> GetByUsername(string username);
        public Task<User?> GetByEmail(string email);

        public Task<User?> GetByIdAsync(Guid userId);
        public Task UpdateAsync(User user);
    }
}
