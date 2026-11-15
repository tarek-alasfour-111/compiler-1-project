grammar ThymeleafHtml;

// ==================== Parser Rules ====================
document
    : doctype? element* EOF
    ;

doctype
    : DOCTYPE_TAG
    ;

element
    : openTag content* closeTag
    | selfClosingTag
    ;

openTag
    : '<' TAG_NAME attribute* '>'
    ;

closeTag
    : '</' TAG_NAME '>'
    ;

selfClosingTag
    : '<' TAG_NAME attribute* '/>'
    | '<' VOID_TAG attribute* '>'
    ;

attribute
    : TH_ATTR '=' ATTR_VALUE
    | ATTR_NAME '=' ATTR_VALUE
    | ATTR_NAME
    ;

content
    : element
    | TEXT
    ;

// ==================== Lexer Rules ====================
VOID_TAG    : 'img' | 'input' | 'br' | 'hr' | 'meta' | 'link' ;
TH_ATTR     : 'th:' [a-zA-Z0-9_-]+ ;
TAG_NAME    : [a-zA-Z][a-zA-Z0-9-]* ;
ATTR_NAME   : [a-zA-Z_:][a-zA-Z0-9_.:-]* ;
ATTR_VALUE  : '"' .*? '"' | '\'' .*? '\'' ;
TEXT        : ~[<]+ ;
COMMENT     : '<!--' .*? '-->' -> skip ;
WS          : [ \t\r\n]+ -> skip ;
DOCTYPE_TAG : '<!DOCTYPE' [ \t\r\n]* [a-zA-Z0-9\-_]+ [^>]* '>' ;