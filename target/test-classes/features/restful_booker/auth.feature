Feature: Authenticate User

  Background:
    * url baseUrl
    * def requestBody =
    """
    {
      "username": "admin",
      "password": "password123"
    }
    """

  Scenario: Generate and Store Authentication Token
    Given path '/auth'
    And request requestBody
    When method POST
    Then status 200
    * def token = response.token
    * print 'Token:', token
    * def result = { token: token }
      # Store the result object (containing the token) in Karate's global context for access in other feature files or scenarios
    * karate.set('result', result)
