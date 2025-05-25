package features;

import com.intuit.karate.junit5.Karate;

class TestMainFlowRunner {
    
    @Karate.Test
    Karate testUsers() {
        return Karate.run("restful_booker/mainFlow").relativeTo(getClass());
    }
}
