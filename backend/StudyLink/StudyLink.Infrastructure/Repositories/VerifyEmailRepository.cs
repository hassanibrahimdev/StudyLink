using Microsoft.EntityFrameworkCore;
using StudyLink.Domain.Entities;
using StudyLink.Domain.Interfaces.Repositories.AuthRepository;
using StudyLink.Infrastructure.Persistence;

namespace StudyLink.Infrastructure.Repositories
{
    public class VerifyEmailRepository : IVerifyEmailRepository
    {
        private readonly StudyLinkDbContext _context;
        public VerifyEmailRepository(StudyLinkDbContext context)
        {
            _context = context;
        }
        public async Task CreateAsync(string code, Guid userId)
        {
            var verifyEmail = await _context.VerifyEmails.FirstOrDefaultAsync(v => v.UserId == userId);
            var hashedCode = BCrypt.Net.BCrypt.HashPassword(code);
            var now = DateTime.UtcNow;


            if (verifyEmail != null)
            {
                verifyEmail.Code = hashedCode;
                verifyEmail.CreatedAt = now;
                verifyEmail.ExpiredAt = now.AddMinutes(2);
                verifyEmail.IsUsed = false;
            }
            else
            {
                verifyEmail = new VerifyEmail
                {
                    IsUsed = false,
                    Code = hashedCode,
                    CreatedAt = now,
                    ExpiredAt = now.AddMinutes(2),
                    UserId = userId,
                };

                await _context.VerifyEmails.AddAsync(verifyEmail);
            }
            
            await _context.SaveChangesAsync();
        }

        public async Task<VerifyEmail?> GetAsync(Guid userId) {
            return await _context.VerifyEmails.FirstOrDefaultAsync((v)=>v.UserId == userId);
        }

        public async Task UpdateAsync(VerifyEmail verifyEmail)
        {
            _context.VerifyEmails.Update(verifyEmail);
            await _context.SaveChangesAsync();
        }
    }
}
