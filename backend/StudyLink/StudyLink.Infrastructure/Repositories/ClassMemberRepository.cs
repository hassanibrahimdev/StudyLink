using Microsoft.EntityFrameworkCore;
using StudyLink.Application.DTOs.ClassDTOs;
using StudyLink.Application.Interfaces.Repositories.ClassRepositories;
using StudyLink.Domain.Entities;
using StudyLink.Domain.Enums;
using StudyLink.Infrastructure.Persistence;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace StudyLink.Infrastructure.Repositories
{
    public class ClassMemberRepository : IClassMemberRepository
    {

        private readonly StudyLinkDbContext _context;
        public ClassMemberRepository(StudyLinkDbContext context)
        {
            _context = context;
        }

        public async Task<bool> ExistsByClassIdAndUserId(Guid classId, Guid userId)
        {
            return await _context.ClassMembers.AnyAsync(x => x.ClassId == classId && x.UserId == userId);
        }

        public async Task SaveAsync(CreateClassMemberDTO createClassDto)
        {
            ClassMember classMember = new ClassMember
            {
                ClassId = createClassDto.ClassId,
                UserId = createClassDto.UserId,
                Role = createClassDto.Role,
                JoinedAt = createClassDto.JoinedAt
            };
            await _context.ClassMembers.AddAsync(classMember);
            await _context.SaveChangesAsync();

        }
        public async Task DeleteByClassIdAndUserId(Guid classId, Guid userId)
        {
            var classMember = await _context.ClassMembers.FirstOrDefaultAsync(x => x.ClassId == classId && x.UserId == userId);
            if (classMember != null)
            {
                _context.ClassMembers.Remove(classMember);
                await _context.SaveChangesAsync();
            }
        }

        public async Task<List<User>> GetAdminsByClassId(Guid classId)
        {
            return await _context.ClassMembers
                .Where(x => x.ClassId == classId)
                .Where(x => x.Role == ClassMemberRole.Admin)
                .Select(x => x.User)
                .Where(x => x != null)
                .ToListAsync();
        }

        public async Task<List<User>> GetStudentsByClassId(Guid classId)
        {
            return await _context.ClassMembers
                .Where(x => x.ClassId == classId)
                .Where(x => x.Role == ClassMemberRole.Student)
                .Select(x => x.User)
                .Where(x => x != null)
                .ToListAsync();
        }

        public async Task<ClassMember?> GetByClassIdAndUserId(Guid classId, Guid userId)
        {
            return await _context.ClassMembers.FirstOrDefaultAsync(x => x.ClassId == classId && x.UserId == userId);
        }
    }
}
