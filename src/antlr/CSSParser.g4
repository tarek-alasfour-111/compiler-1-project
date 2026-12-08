parser grammar CSSParser;
options { tokenVocab=CSSLexer; }
stylesheet: ruleOrAtRule* EOF;
ruleOrAtRule: atRule | styleRule;
atRule: AT_KEYWORD atRulePrelude? (SEMI | LBRACE ruleOrAtRule* RBRACE);
atRulePrelude: componentValue+;
styleRule: selectorList LBRACE declarationList RBRACE;
selectorList: selector (COMMA selector)*;
selector: selectorPart+;
selectorPart: IDENT | HASH | STAR | DOT IDENT | GT | PLUS | TILDE | COLON (IDENT | selectorFunction)?
 | LBRACK attributeSelector RBRACK | PIPE IDENT;
attributeSelector: IDENT ( (EQUALS|TILDE|PIPE|CARET|DOLLAR|STAR) (EQUALS)? (IDENT|STRING|HASH) )? (COLON IDENT)?;
selectorFunction: LPAREN (selectorPart|componentValue)* RPAREN;
declarationList: (declaration SEMI)* declaration? SEMI?;
declaration: IDENT COLON componentValue+ IMPORTANT?;
componentValue: IDENT|HASH|NUMBER|DIMENSION|STRING|URL|IMPORTANT|AT_KEYWORD|COLON|COMMA|DOT|SLASH|PLUS|MINUS|STAR|LPAREN componentValue* RPAREN|LBRACK componentValue* RBRACK|PIPE|CARET|DOLLAR|EQUALS|OTHER;
