using StudyLink.Application.DTOs;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace StudyLink.Application.Interfaces.Services
{
    public interface IAuthService
    {
        public Task CreateUserAccount(SignUpUsingPasswordDTO dto);
        public Task<bool> CheckUsername(string username);
    }
}
