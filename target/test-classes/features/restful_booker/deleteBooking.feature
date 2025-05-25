# file: classpath:features/users/deleteBooking.feature
Feature: Delete a booking

Background:
    * url baseUrl

  Scenario: Delete booking by ID
    * configure headers = { 'Content-Type': 'application/json', 'Accept': 'application/json', 'Authorization': 'Basic YWRtaW46cGFzc3dvcmQxMjM=' }
    * path '/booking/' + bookingId
    * method DELETE
    * status 201
    * print 'Deleted booking ID:', bookingId
    * match response == "Created"

