using Microsoft.EntityFrameworkCore;
using StudyLink.Application.DTOs;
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
            return  await _context.Users.AnyAsync(x=>x.Email == email);
        }

        public async Task<bool> ExistsByUsernameAsync(string username)
        {
            return await _context.Users.AnyAsync(x=>x.Username == username);
        }

        public async Task SaveAsync(SignUpUsingPasswordDTO dto)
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
        }
    }
}
