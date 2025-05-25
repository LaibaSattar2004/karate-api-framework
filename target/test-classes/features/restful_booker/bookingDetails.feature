Feature: Booking Details Verification
  Background:
    * url baseUrl

  Scenario: Verify depositPaid is true for booking ID
    # bookingId is passed in when calling this feature
    * configure headers = { 'Content-Type': 'application/json', 'Accept': 'application/json' }
    Given path 'booking', bookingId
    When method GET
    Then status 200
    * match response.depositpaid == true
