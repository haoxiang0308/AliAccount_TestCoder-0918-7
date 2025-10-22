# Zig Point Structure Example

This project demonstrates a Zig structure for storing point information and saving it to a file with a random name.

## Files

- `point_structure.zig`: Contains the Zig structure definition for a point with methods for initialization and calculating distance from origin.
- `point_uny95nd9h5.txt`: Example output file with point coordinates (created with random name).
- `generate_point_file.py`: Python script that simulates the Zig structure and creates a file with random name containing point data.

## Structure Definition

The Zig structure `Point` contains:
- `x: f32` - x-coordinate
- `y: f32` - y-coordinate
- `init()` - constructor function
- `distanceFromOrigin()` - calculates distance from origin

## Output

The example creates a file with random name containing the point coordinates in the format: `x: <value>, y: <value>`