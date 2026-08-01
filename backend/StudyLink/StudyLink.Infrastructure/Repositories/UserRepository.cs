using Microsoft.EntityFrameworkCore;
using StudyLink.Application.DTOs.AuthDTOs;
using StudyLink.Domain.Entities;
using StudyLink.Domain.Enums;
using StudyLink.Domain.Interfaces.Repositories.AuthRepository;
using StudyLink.Infrastructure.Persistence;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace StudyLink.Infrastructure.Repositories
{
    public class UserRepository : IUserRepository
    {
        private readonly StudyLinkDbContext _context;
        public UserRepository(StudyLinkDbContext context)
        {
            _context = context;
        }

        public async Task<bool> ExistsByEmailAsync(string email)
        {
            return await _context.Users.AnyAsync(x => x.Email == email);
        }

        public async Task<bool> ExistsByUsernameAsync(string username)
        {
            return await _context.Users.AnyAsync(x => x.Username == username);
        }


        public async Task<User?> GetByIdAsync(Guid userId)
        {
            return await _context.Users.FirstOrDefaultAsync(u => u.Id == userId);

        }

        public async Task<User?> GetByEmail(string email)
        {
            return await _context.Users.FirstOrDefaultAsync(u => u.Email == email);
        }



        public async Task<User?> GetByUsername(string username)
        {
            return await _context.Users.FirstOrDefaultAsync(u => u.Username == username);

        }

        public async Task<User> SaveAsync(SignUpUsingPasswordDTO dto)
        {
            User user = new User
            {
                FirstName = dto.FirstName,
                LastName = dto.LastName,
                Username = dto.Username,
                Email = dto.Email,
                Password = BCrypt.Net.BCrypt.HashPassword(dto.Password),
            };
            await _context.Users.AddAsync(user);
            await _context.SaveChangesAsync();
            return user;
        }
        public async Task<User> SaveAsync(SignUpUsingGoogleDTO dto)
        {
            User user = new User
            {
                FirstName = dto.FirstName,
                LastName = dto.LastName,
                Username = dto.Username,
                Email = dto.Email,
                Provider = AuthProvider.Google,
                ProviderId = dto.ProviderId,
                EmailConfirmed = dto.EmailVerified,
                LastLoginAt = DateTime.UtcNow,
            };
            await _context.Users.AddAsync(user);
            await _context.SaveChangesAsync();
            return user;
        }
        public async Task<User> SaveAsync(SignUpUsingGithubDTO dto)
        {
            User user = new User
            {
                FirstName = dto.FirstName,
                LastName = dto.LastName,
                Username = dto.Username,
                Email = dto.Email,
                Provider = AuthProvider.Github,
                ProviderId = dto.ProviderId,
                EmailConfirmed = dto.EmailVerified,
                LastLoginAt = DateTime.UtcNow,
            };
            await _context.Users.AddAsync(user);
            await _context.SaveChangesAsync();
            return user;
        }

        public async Task UpdateAsync(User user)
        {
            _context.Users.Update(user);
            await _context.SaveChangesAsync();
        }
    }
}
