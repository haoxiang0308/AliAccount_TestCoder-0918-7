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

        // GET: api/random
        [HttpGet]
        public IActionResult Get()
        {
            var randomValue = new { 
                Id = new Random().Next(1, 100), 
                Name = $"Random Item {new Random().Next(1000, 9999)}",
                Timestamp = DateTime.UtcNow 
            };
            
            return Ok(randomValue);
        }

        // GET: api/random/5
        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            var randomValue = new { 
                Id = id, 
                Name = $"Random Item {id}",
                Value = new Random().Next(1, 100),
                Timestamp = DateTime.UtcNow 
            };
            
            return Ok(randomValue);
        }

        // POST: api/random
        [HttpPost]
        public IActionResult Post([FromBody] RandomItem item)
        {
            if (item == null)
            {
                return BadRequest("Item cannot be null");
            }

            var result = new { 
                Id = new Random().Next(1, 1000), 
                Name = item.Name,
                Value = item.Value,
                CreatedAt = DateTime.UtcNow 
            };

            return CreatedAtAction(nameof(Get), new { id = result.Id }, result);
        }

        // PUT: api/random/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] RandomItem item)
        {
            if (item == null || id != item.Id)
            {
                return BadRequest("Invalid data");
            }

            var updatedItem = new { 
                Id = id, 
                Name = item.Name,
                Value = item.Value,
                UpdatedAt = DateTime.UtcNow 
            };

            return Ok(updatedItem);
        }

        // DELETE: api/random/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            // Simulate deletion
            _logger.LogInformation($"Item with ID {id} was deleted");
            
            return NoContent();
        }
    }

    public class RandomItem
    {
        public int Id { get; set; }
        public string? Name { get; set; }
        public int Value { get; set; }
    }
}