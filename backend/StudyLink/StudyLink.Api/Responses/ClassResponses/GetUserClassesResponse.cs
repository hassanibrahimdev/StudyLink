namespace StudyLink.Api.Responses.ClassResponses
{
    public class GetUserClassesResponse
    {
        public Guid Id { get; set; }
        public string Name { get; set; }
        public string? Description { get; set; }
        public required string JoinCode { get; set; }
        public bool IsPrivate { get; set; }
        public bool IsArchived { get; set; }
        public DateTime CreatedAt { get; set; }

    }
}
