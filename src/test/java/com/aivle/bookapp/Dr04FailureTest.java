package com.aivle.bookapp;

import static org.junit.jupiter.api.Assertions.fail;

import org.junit.jupiter.api.Test;

class Dr04FailureTest {

    @Test
    void intentionalFailure() {
        fail("DR-04 intentional test failure");
    }
}