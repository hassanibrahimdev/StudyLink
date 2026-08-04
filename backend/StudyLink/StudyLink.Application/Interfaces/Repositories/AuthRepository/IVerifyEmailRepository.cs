using StudyLink.Domain.Entities;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace StudyLink.Domain.Interfaces.Repositories.AuthRepository
{
    public interface IVerifyEmailRepository
    {
        Task CreateAsync(string code, Guid userId);
        Task<VerifyEmail?> GetAsync(Guid userId);
        Task UpdateAsync(VerifyEmail verifyEmail);
    }
}
