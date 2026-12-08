parser grammar ThymeleafParser;
options { tokenVocab=ThymeleafLexer; }
expressionFile: expression EOF;
expression: wrappedExpression | conditionalExpression;
wrappedExpression: (VARIABLE_EXPR|SELECTION_EXPR|MESSAGE_EXPR) expression CLOSE_EXPR
 | LINK_EXPR linkBody CLOSE_EXPR | FRAGMENT_EXPR fragmentBody CLOSE_EXPR;
linkBody: linkPart* (LPAREN linkParameterList? RPAREN)?;
linkPart: IDENTIFIER|STRING|NUMBER|SLASH|DOT|MINUS|OTHER;
linkParameterList: linkParameter (COMMA linkParameter)*;
linkParameter: IDENTIFIER ASSIGN (wrappedExpression|expression);
fragmentBody: (templatePath (COLON fragmentSelector)? (LPAREN argumentList? RPAREN)?) | expression;
templatePath: (IDENTIFIER|STRING) (SLASH IDENTIFIER)*;
fragmentSelector: IDENTIFIER (DOT IDENTIFIER)*;
conditionalExpression: orExpression (QUESTION expression COLON expression)?;
orExpression: andExpression (OR andExpression)*;
andExpression: equalityExpression (AND equalityExpression)*;
equalityExpression: relationalExpression ((EQ|NE) relationalExpression)*;
relationalExpression: additiveExpression ((LT|GT|LE|GE) additiveExpression)*;
additiveExpression: multiplicativeExpression ((PLUS|MINUS) multiplicativeExpression)*;
multiplicativeExpression: unaryExpression ((STAR|SLASH|PERCENT) unaryExpression)*;
unaryExpression: (NOT|PLUS|MINUS) unaryExpression | postfixExpression;
postfixExpression: primaryExpression (DOT IDENTIFIER | SAFE_NAV IDENTIFIER | LBRACK expression RBRACK | LPAREN argumentList? RPAREN | ELVIS primaryExpression)*;
primaryExpression: IDENTIFIER | STRING | NUMBER | BOOLEAN | NULL | LPAREN expression RPAREN | PIPE inlineText PIPE;
argumentList: expression (COMMA expression)*;
inlineText: (IDENTIFIER|STRING|NUMBER|PLUS|MINUS|DOT|COLON|COMMA|WS|OTHER)+;
