# Karate API Test Automation Framework

This is an API test automation framework built using [Karate DSL](https://github.com/karatelabs/karate) with **JUnit 5**, designed to test the [Restful Booker API](https://restful-booker.herokuapp.com/) and similar services. It includes end-to-end feature flows and supports environment configuration, token handling, and report generation.

---

## Project Structure

```
karate/
├── src/
│   └── test/
│       └── java/
│           └── features/
│               ├── restful_booker/
│               │   ├── auth.feature
│               │   ├── createBooking.feature
│               │   ├── getBooking.feature
│               │   ├── updateBooking.feature
│               │   ├── deleteBooking.feature
│               │   └── mainFlow\.feature
│               ├── MainRunnerTest.java
│               └── TestRunner.java
├── karate-config.js
├── pom.xml
└── README.md

````

---

## Prerequisites

- Java 17
- Maven 3.6+
- Git

---

## Getting Started

### Clone the repository

```bash
git clone https://github.com/jr-naimat-ullah-khan/Karate-API-Framework.git
cd karate
````

---

## ▶Running Tests

### Run Main Flow Test (JUnit 5)

```bash
mvn -Dtest=features.MainRunnerTest test
```

This executes the `mainFlow.feature`, which chains multiple API operations like:

* Authentication token retrieval
* Booking creation
* Fetching booking details
* Updating booking
* Deleting booking

>  Note: You can use the `relativeTo(getClass())` method in the runner to handle file resolution cleanly.

### Run All Tests (Matching `*Test.java` files)

```bash
mvn clean test
```

Maven Surefire will run all test classes ending with `*Test.java`.

---

## Environment Configuration

Karate supports environment-based configurations using a JavaScript file:

### `karate-config.js`
```javascript
function() {
  var env = karate.env || 'dev';
  karate.log('Environment:', env);
  var config = {
    baseUrl: 'https://restful-booker.herokuapp.com'
  };
  return config;
}
```

### To run tests with a specific environment:

```bash
mvn test -Dkarate.env=dev
```

---

## Reports

After running tests, reports are generated at:

```
target/karate-reports/
```

Open `karate-summary.html` to view detailed execution results.

---

## Clean and Build

```bash
mvn clean install
```

---

## Sample Feature Snippet: Auth Token

```gherkin
Scenario: Generate Auth Token
  Given path '/auth'
  And request requestBody
  When method POST
  Then status 200
  * def token = response.token
  * def result = { token: token }
  # Store token globally
  * karate.set('result', result)
```

---

## Author

** Muhammad Naimatullah Khan**
---

## Notes
https://www.notion.so/KARATE-1fe8fb7b8ffa80319cebe1d82bcb131b?pvs=4

## License

This project is licensed under the MIT License.

For more information, please refer to the [LICENSE](LICENSE) file in the root directory of this repository.
