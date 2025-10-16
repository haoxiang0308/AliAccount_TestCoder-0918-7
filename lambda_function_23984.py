import json


def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Parameters:
    event (dict): The event data passed to the Lambda function
    context (object): The runtime information of the Lambda function
    
    Returns:
    dict: A response object with success status and message
    """
    # Create a success response
    response = {
        'statusCode': 200,
        'headers': {
            'Content-Type': 'application/json'
        },
        'body': json.dumps({
            'message': 'Success! The Lambda function executed successfully.',
            'status': 'success'
        })
    }
    
    return response


# Example invocation (for testing purposes)
if __name__ == "__main__":
    # Simulate an event and context
    test_event = {}
    test_context = type('Context', (), {'function_name': 'test'})()
    
    result = lambda_handler(test_event, test_context)
    print(json.dumps(result, indent=2))