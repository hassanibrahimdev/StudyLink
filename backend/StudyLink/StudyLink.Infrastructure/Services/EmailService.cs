using MailKit.Net.Smtp;
using MailKit.Security;
using Microsoft.Extensions.Options;
using MimeKit;
using StudyLink.Domain.Entities;
using StudyLink.Domain.Interfaces.Services;
using StudyLink.Infrastructure.Settings;


namespace StudyLink.Infrastructure.Services
{
    public sealed class EmailService : IEmailService
    {
        private readonly EmailSettings _settings;

        public EmailService(IOptions<EmailSettings> settings)
        {
            _settings = settings.Value;
        }
        public async Task SendEmailAsync(string toEmail, string subject, string body, IEnumerable<EmailAttachements>? attachments = null)
        {
            var message = new MimeMessage();

            message.From.Add(new MailboxAddress(_settings.DisplayName, _settings.Email));

            message.To.Add(MailboxAddress.Parse(toEmail));

            message.Subject = subject;

            var builder = new BodyBuilder
            {
                HtmlBody = body
            };

            if (attachments is not null)
            {
                foreach (var attachment in attachments)
                {
                    builder.Attachments.Add(attachment.FileName, attachment.Content, ContentType.Parse(attachment.ContentType));
                }
            }

            message.Body = builder.ToMessageBody();

            using var smtp = new SmtpClient();

            await smtp.ConnectAsync(_settings.Host, _settings.Port, SecureSocketOptions.StartTls);

            await smtp.AuthenticateAsync(_settings.Email, _settings.Password);

            await smtp.SendAsync(message);

            await smtp.DisconnectAsync(true);
        }
    }
}
