function redact_pii(tag, timestamp, record)
    if record["log"] then
        record["log"] = string.gsub(record["log"],
            "[%w._%+-]+@[%w._%+-]+",
            "[EMAIL_REDACTED]")
        record["log"] = string.gsub(record["log"],
            "%d%d%d%-%d%d%d%-%d%d%d%d",
            "[PHONE_REDACTED]")
        record["log"] = string.gsub(record["log"],
            "%d%d%d%-%d%d%-%d%d%d%d",
            "[SSN_REDACTED]")
    end
    if record["details"] then
        record["details"] = string.gsub(record["details"],
            "%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x",
            "[UUID_REDACTED]")
    end
    record["gdpr_processed"] = true
    record["redaction_timestamp"] = os.date("!%Y-%m-%dT%H:%M:%SZ")
    return 2, timestamp, record
end
