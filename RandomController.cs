using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomController : ControllerBase
    {
        private readonly ILogger<RandomController> _logger;

        public RandomController(ILogger<RandomController> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult Get()
        {
            var randomValues = new[]
            {
                new { Id = 1, Name = "Item 1", Value = new Random().Next(1, 100) },
                new { Id = 2, Name = "Item 2", Value = new Random().Next(1, 100) },
                new { Id = 3, Name = "Item 3", Value = new Random().Next(1, 100) }
            };

            return Ok(randomValues);
        }

        [HttpGet("{id}")]
        public IActionResult GetById(int id)
        {
            if (id <= 0)
            {
                return BadRequest("Invalid ID");
            }

            var item = new { Id = id, Name = $"Item {id}", Value = new Random().Next(1, 100) };
            return Ok(item);
        }

        [HttpPost]
        public IActionResult Create([FromBody] object data)
        {
            // In a real application, you would validate and process the data
            _logger.LogInformation("Creating new item with data: {@Data}", data);
            
            return Ok(new { Success = true, Message = "Item created successfully" });
        }

        [HttpPut("{id}")]
        public IActionResult Update(int id, [FromBody] object data)
        {
            if (id <= 0)
            {
                return BadRequest("Invalid ID");
            }

            _logger.LogInformation("Updating item {Id} with data: {@Data}", id, data);
            
            return Ok(new { Success = true, Message = $"Item {id} updated successfully" });
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
            {
                return BadRequest("Invalid ID");
            }

            _logger.LogInformation("Deleting item {Id}", id);
            
            return Ok(new { Success = true, Message = $"Item {id} deleted successfully" });
        }
    }
}