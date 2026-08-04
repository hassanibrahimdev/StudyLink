using StudyLink.Domain.Entities;
using StudyLink.Domain.Interfaces.Repositories.AuthRepository;
using StudyLink.Infrastructure.Persistence;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace StudyLink.Infrastructure.Repositories
{
    public class UserSessionRepository : IUserSessionRepository
    {
        private readonly StudyLinkDbContext _context;
        public UserSessionRepository(StudyLinkDbContext context)
        {
            _context = context;
        }

        public async Task SaveAsync(Guid userId, string refreshToken, string? deviceInfo, string? ipAddress)
        {
            DateTime now = DateTime.UtcNow;
            UserSession session = new UserSession
            {
                UserId = userId,
                DeviceInfo = deviceInfo,
                RefreshToken = BCrypt.Net.BCrypt.HashPassword(refreshToken),
                IpAddress = ipAddress,
                LoginAt = now,
                ExpiresAt = now.AddDays(30),
                IsRevoked=false,
            };
            await _context.UserSessions.AddAsync(session);
            await _context.SaveChangesAsync();
        }
    }
}
