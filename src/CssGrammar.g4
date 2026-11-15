grammar CssGrammar;

// ==================== Parser Rules ====================
stylesheet
    : ruleSet* EOF
    ;

ruleSet
    : selector (',' selector)* '{' declaration* '}'
    ;

selector
    : '.' IDENTIFIER
    | '#' IDENTIFIER
    | IDENTIFIER
    ;

declaration
    : PROPERTY ':' value+ ';'
    ;

value
    : IDENTIFIER
    | NUMBER UNIT?
    | HEX_COLOR
    | STRING
    ;

// ==================== Lexer Rules ====================
PROPERTY    : [a-zA-Z-]+ ;
HEX_COLOR   : '#' [0-9a-fA-F]+ ;
NUMBER      : [0-9]+ ('.' [0-9]+)? ;
UNIT        : 'px' | '%' | 'em' | 'rem' | 'vh' | 'vw' ;
IDENTIFIER  : [a-zA-Z_-][a-zA-Z0-9_-]* ;
STRING : '"' .*? '"' | '\'' .*? '\'' ;
COMMENT     : '/*' .*? '*/' -> skip ;
WS          : [ \t\r\n]+ -> skip ;