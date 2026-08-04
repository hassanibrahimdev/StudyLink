using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Transactions;

namespace StudyLink.Application.Interfaces.Repositories.ClassRepositories
{
    public interface IUnitOfWork
    {
        Task ExecuteTransactionAsync(Func<Task> action);
    }
}
