using StudyLink.Application.DTOs.ClassDTOs;
using StudyLink.Domain.Entities;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace StudyLink.Application.Interfaces.Repositories.ClassRepositories
{
    public interface IClassMemberRepository 
    {
        public Task SaveAsync(CreateClassMemberDTO createClassDto);
        public Task<bool> ExistsByClassIdAndUserId(Guid classId, Guid userId);
        public Task DeleteByClassIdAndUserId(Guid classId, Guid userId);
        public Task<List<User>> GetAdminsByClassId(Guid classId);
        public Task<List<User>> GetStudentsByClassId(Guid classId);
        public Task<ClassMember?> GetByClassIdAndUserId(Guid classId, Guid userId);
    }
}
