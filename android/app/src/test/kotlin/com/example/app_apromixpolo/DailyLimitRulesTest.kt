package com.example.app_apromixpolo

import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class DailyLimitRulesTest {
    private val minute = 60_000L

    @Test
    fun noWarningBelowTheLimit() {
        assertFalse(DailyLimitRules.shouldWarn(44 * minute, 45, 0))
    }

    @Test
    fun warnsWhenTheLimitIsReached() {
        assertTrue(DailyLimitRules.shouldWarn(45 * minute, 45, 0))
    }

    @Test
    fun warnsOnlyOnce() {
        assertFalse(DailyLimitRules.shouldWarn(60 * minute, 45, 45))
    }

    @Test
    fun aNewLimitCanWarnAgain() {
        assertTrue(DailyLimitRules.shouldWarn(60 * minute, 30, 45))
    }

    @Test
    fun noLimitNeverWarns() {
        assertFalse(DailyLimitRules.shouldWarn(500 * minute, 0, 0))
    }
}
