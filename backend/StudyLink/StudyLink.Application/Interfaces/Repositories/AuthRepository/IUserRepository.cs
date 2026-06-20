using StudyLink.Application.DTOs;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace StudyLink.Domain.Interfaces.Repositories.AuthRepository
{
    public interface IUserRepository
    {
        public Task SaveAsync(SignUpUsingPasswordDTO dto);
        public Task<bool> ExistsByEmailAsync(string email);
        public Task<bool> ExistsByUsernameAsync(string username);
    }
}
