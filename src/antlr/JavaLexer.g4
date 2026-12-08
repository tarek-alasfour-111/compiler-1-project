lexer grammar JavaLexer;

PACKAGE:'package'; IMPORT:'import'; MODULE:'module'; OPEN:'open'; REQUIRES:'requires'; EXPORTS:'exports'; OPENS:'opens'; TO:'to'; USES:'uses'; PROVIDES:'provides'; WITH:'with'; TRANSITIVE:'transitive';
PACKAGE_PRIVATE:'package-private'; STATIC:'static'; CLASS:'class'; INTERFACE:'interface';
ENUM:'enum'; RECORD:'record'; EXTENDS:'extends'; IMPLEMENTS:'implements'; PERMITS:'permits';
PUBLIC:'public'; PROTECTED:'protected'; PRIVATE:'private'; ABSTRACT:'abstract'; FINAL:'final';
NATIVE:'native'; SYNCHRONIZED:'synchronized'; TRANSIENT:'transient'; VOLATILE:'volatile';
STRICTFP:'strictfp'; DEFAULT:'default'; VOID:'void'; BOOLEAN:'boolean'; BYTE:'byte'; SHORT:'short';
INT:'int'; LONG:'long'; CHAR:'char'; FLOAT:'float'; DOUBLE:'double';
IF:'if'; ELSE:'else'; SWITCH:'switch'; CASE:'case'; WHILE:'while'; DO:'do'; FOR:'for';
CONST:'const'; GOTO:'goto';
BREAK:'break'; CONTINUE:'continue'; RETURN:'return'; THROW:'throw'; THROWS:'throws';
TRY:'try'; CATCH:'catch'; FINALLY:'finally'; NEW:'new'; THIS:'this'; SUPER:'super';
INSTANCEOF:'instanceof'; ASSERT:'assert'; VAR:'var'; YIELD:'yield';
TRUE:'true'; FALSE:'false'; NULL:'null';

LPAREN:'('; RPAREN:')'; LBRACE:'{'; RBRACE:'}'; LBRACK:'['; RBRACK:']';
SEMI:';'; COMMA:','; DOT:'.'; AT:'@'; COLON:':'; QUESTION:'?';
ASSIGN:'='; GT:'>'; LT:'<'; BANG:'!'; TILDE:'~'; EQUAL:'=='; LE:'<=';
GE:'>='; NOTEQUAL:'!='; AND:'&&'; OR:'||'; INC:'++'; DEC:'--';
ADD:'+'; SUB:'-'; MUL:'*'; DIV:'/'; BITAND:'&'; BITOR:'|'; CARET:'^';
MOD:'%'; LSHIFT:'<<'; RSHIFT:'>>'; URSHIFT:'>>>'; ADD_ASSIGN:'+='; SUB_ASSIGN:'-=';
MUL_ASSIGN:'*='; DIV_ASSIGN:'/='; AND_ASSIGN:'&='; OR_ASSIGN:'|='; XOR_ASSIGN:'^=';
MOD_ASSIGN:'%='; LSHIFT_ASSIGN:'<<='; RSHIFT_ASSIGN:'>>='; URSHIFT_ASSIGN:'>>>=';
ARROW:'->'; METHOD_REF:'::'; ELLIPSIS:'...';

HEX_FLOAT_LITERAL: '0' [xX] (HEX_DIGIT+ ('.' HEX_DIGIT*)? | '.' HEX_DIGIT+) [pP] [+-]? DIGIT+ [fFdD]?;
FLOAT_LITERAL
 : DIGIT+ '.' DIGIT* EXPONENT? [fFdD]?
 | '.' DIGIT+ EXPONENT? [fFdD]?
 | DIGIT+ EXPONENT [fFdD]?
 | DIGIT+ [fFdD]
 ;
INTEGER_LITERAL
 : '0' [xX] HEX_DIGIT (HEX_DIGIT|'_')* [lL]?
 | '0' [bB] [01] ([01]|'_')* [lL]?
 | '0' [0-7] ([0-7]|'_')* [lL]?
 | DIGIT (DIGIT|'_')* [lL]?
 ;
CHAR_LITERAL:'\'' (ESCAPE|~['\\\r\n]) '\'';
STRING_LITERAL:'"' (ESCAPE|~["\\\r\n])* '"';
TEXT_BLOCK:'"""' .*? '"""';
IDENTIFIER: JAVA_LETTER JAVA_LETTER_OR_DIGIT*;

fragment DIGIT:[0-9];
fragment HEX_DIGIT:[0-9a-fA-F];
fragment EXPONENT:[eE][+-]?DIGIT+;
fragment ESCAPE:'\\' [btnfr"'\\] | '\\' [0-7] [0-7]? [0-7]? | '\\' 'u'+ HEX_DIGIT HEX_DIGIT HEX_DIGIT HEX_DIGIT;
fragment JAVA_LETTER:[a-zA-Z_$] | [\u0080-\uFFFF];
fragment JAVA_LETTER_OR_DIGIT:JAVA_LETTER|DIGIT;

LINE_COMMENT:'//' ~[\r\n]* -> channel(HIDDEN);
BLOCK_COMMENT:'/*' .*? '*/' -> channel(HIDDEN);
WS:[ \t\r\n\f]+ -> channel(HIDDEN);
ERROR_CHAR: .;
