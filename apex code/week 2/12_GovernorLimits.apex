
// OBJECTIVE 9 & 10 - GOVERNOR LIMITS

System.debug('===== GOVERNOR LIMITS =====');

// SOQL Query Limits
System.debug('SOQL Queries Used: ' + Limits.getQueries());
System.debug('SOQL Query Limit: ' + Limits.getLimitQueries());

// SOQL Records Limits
System.debug('SOQL Rows Used: ' + Limits.getQueryRows());
System.debug('SOQL Rows Limit: ' + Limits.getLimitQueryRows());

// DML Statement Limits
System.debug('DML Statements Used: ' + Limits.getDmlStatements());
System.debug('DML Statement Limit: ' + Limits.getLimitDmlStatements());

// DML Records Limits
System.debug('DML Rows Used: ' + Limits.getDmlRows());
System.debug('DML Rows Limit: ' + Limits.getLimitDmlRows());

// CPU Time Limits
System.debug('CPU Time Used: ' + Limits.getCpuTime());
System.debug('CPU Time Limit: ' + Limits.getLimitCpuTime());

System.debug('===== END =====');
