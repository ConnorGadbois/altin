import os
import strutils

import utils

const
    IMPLANT_ID*: string = getEnv(obf("IMPLANT_ID"), obf("tombili"))
    SERVER_BASE_URL*: string = getEnv(obf("SERVER_BASE_URL"), "")
    USER_AGENT*: string = getEnv(obf("SERVER_BASE_URL"), "")
    REG_FAIL_LIMIT*: int = parseInt(getEnv(obf("REG_FAIL_LIMIT"), obf("10"))) # 0 for no limit
    REG_FAIL_RETRY_SLEEP*: int = parseInt(getEnv(obf("REG_FAIL_RETRY_SLEEP"), obf("10"))) # seconds
    CHECKIN_SLEEP*: int = parseInt(getEnv(obf("CHECKIN_SLEEP"), obf("10"))) # seconds
    CHECKIN_SLEEP_JITTER*: int = parseInt(getEnv(obf("CHECKIN_SLEEP_JITTER"), obf("5"))) # seconds
    XOR_KEY*: string = getEnv(obf("XOR_KEY"), "") # must be a key in the server's key list
