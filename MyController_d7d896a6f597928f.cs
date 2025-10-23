using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class MyController_d7d896a6f597928f : ControllerBase
    {
        private readonly ILogger<MyController_d7d896a6f597928f> _logger;

        public MyController_d7d896a6f597928f(ILogger<MyController_d7d896a6f597928f> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult Get()
        {
            var data = new[]
            {
                new { Id = 1, Name = "Sample Data 1", Description = "This is sample data" },
                new { Id = 2, Name = "Sample Data 2", Description = "This is more sample data" },
                new { Id = 3, Name = "Sample Data 3", Description = "This is even more sample data" }
            };
            
            return Ok(data);
        }

        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            var item = new { Id = id, Name = $"Item {id}", Description = $"This is item {id}" };
            return Ok(item);
        }

        [HttpPost]
        public IActionResult Post([FromBody] dynamic requestData)
        {
            _logger.LogInformation("POST request received");
            return Ok(new { 
                message = "Data received successfully", 
                id = new Random().Next(1, 1000),
                timestamp = DateTime.UtcNow 
            });
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] dynamic requestData)
        {
            _logger.LogInformation($"PUT request received for ID: {id}");
            return Ok(new { 
                message = $"Data updated for ID: {id}", 
                id = id, 
                timestamp = DateTime.UtcNow 
            });
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            _logger.LogInformation($"DELETE request received for ID: {id}");
            return Ok(new { 
                message = $"Data deleted for ID: {id}", 
                id = id, 
                timestamp = DateTime.UtcNow 
            });
        }
    }
}