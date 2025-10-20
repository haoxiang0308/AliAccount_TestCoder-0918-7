def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Args:
        event: The event object passed to the Lambda function.
        context: The context object passed to the Lambda function.
        
    Returns:
        dict: A response object with a success message.
    """
    # Create the response
    response = {
        'statusCode': 200,
        'headers': {
            'Content-Type': 'application/json'
        },
        'body': {
            'message': 'Success! Lambda function executed successfully.',
            'status': 'success'
        }
    }
    
    return response