grammar SpringController;

// ==================== Parser Rules ====================
compilationUnit
    : packageDecl? importDecl* classDecl EOF
    ;

packageDecl
    : 'package' qualifiedName ';'
    ;

importDecl
    : 'import' qualifiedName ('.' '*')? ';'
    ;

qualifiedName
    : IDENTIFIER ('.' IDENTIFIER)*
    ;

classDecl
    : annotation* 'public'? 'class' IDENTIFIER '{' classBody* '}'
    ;

classBody
    : fieldDecl
    | methodDecl
    ;

fieldDecl
    : annotation* modifier* type IDENTIFIER ('=' expression)? ';'
    ;

methodDecl
    : annotation* modifier* type IDENTIFIER '(' paramList? ')' '{' statement* '}'
    ;

paramList
    : param (',' param)*
    ;

param
    : annotation* type IDENTIFIER
    ;

statement
    : modelAddAttribute
    | returnStatement
    | variableDecl
    | methodCall ';'
    ;


modelAddAttribute
    : IDENTIFIER '.' 'addAttribute' '(' STRING ',' expression ')' ';'
    ;


returnStatement
    : 'return' expression ';'
    ;

variableDecl
    : type IDENTIFIER ('=' expression)? ';'
    ;

methodCall
    : IDENTIFIER ('.' IDENTIFIER)* '(' argList? ')'
    ;

argList
    : expression (',' expression)*
    ;

expression
    : STRING
    | NUMBER
    | IDENTIFIER
    | methodCall
    | 'new' type '(' argList? ')'
    ;

annotation
    : '@' IDENTIFIER ('(' annotationArgs? ')')?
    ;

annotationArgs
    : STRING
    | IDENTIFIER '=' STRING (',' IDENTIFIER '=' STRING)*
    ;

type
    : IDENTIFIER ('<' type (',' type)* '>')? ('[' ']')?
    ;

modifier
    : 'public' | 'private' | 'protected' | 'static' | 'final'
    ;

// ==================== Lexer Rules ====================
IDENTIFIER  : [a-zA-Z_][a-zA-Z0-9_]* ;
STRING      : '"' (~["\\] | '\\' .)* '"' ;
NUMBER      : [0-9]+ ('.' [0-9]+)? ;
COMMENT     : '//' ~[\r\n]* -> skip ;
BLOCK_COMM  : '/*' .*? '*/' -> skip ;
WS          : [ \t\r\n]+ -> skip ;