using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace StudyLink.Application.Interfaces.Services
{
    public interface IGithubService
    {
        public Task<string?> GetAccessTokenAsync(string code,string platform);
        public Task<string?> GetEmailAsync(string accessToken);
        public Task<(string name, string username,string githubId)> GetUserInfoAsync(string accessToken);
    }
}
