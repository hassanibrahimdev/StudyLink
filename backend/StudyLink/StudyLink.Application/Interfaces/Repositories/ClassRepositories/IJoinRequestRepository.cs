using StudyLink.Application.DTOs.ClassDTOs;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace StudyLink.Application.Interfaces.Repositories.ClassRepositories
{
    public interface IJoinRequestRepository
    {
        public Task SaveAsync(CreateJoinRequestDTO dto);
    }
}
