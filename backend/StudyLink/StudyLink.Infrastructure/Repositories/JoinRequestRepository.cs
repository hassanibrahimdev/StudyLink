using StudyLink.Application.DTOs.ClassDTOs;
using StudyLink.Application.Interfaces.Repositories.ClassRepositories;
using StudyLink.Domain.Entities;
using StudyLink.Infrastructure.Persistence;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace StudyLink.Infrastructure.Repositories
{
    public class JoinRequestRepository : IJoinRequestRepository
    {
        private readonly StudyLinkDbContext _context;
        public JoinRequestRepository(StudyLinkDbContext context)
        {
            _context = context;
        }
        public async Task SaveAsync(CreateJoinRequestDTO dto)
        {
            JoinRequest joinRequest = new JoinRequest
            {
                ClassId = dto.ClassId,
                UserId = dto.UserId,
                Status = dto.Status,
                RequestedAt = dto.RequestedAt
            };
            _context.JoinRequests.Add(joinRequest);
            await _context.SaveChangesAsync();
        }
    }
}
