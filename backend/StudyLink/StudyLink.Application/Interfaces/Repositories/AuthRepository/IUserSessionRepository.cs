using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace StudyLink.Domain.Interfaces.Repositories.AuthRepository
{
    public interface IUserSessionRepository
    {
        Task SaveAsync(Guid userId, string refreshToken, string? deviceInfo, string? ipAddress);
    }
}
