package runner;

import com.intuit.karate.junit5.Karate;

public class TestRunner {

    @Karate.Test
    Karate testSignup() {
        return Karate.run("classpath:tests/SignupTest.feature");
    }

    @Karate.Test
    Karate testLogin() {
        return Karate.run("classpath:tests/LoginTest.feature");
    }
}
