parser grammar JavaParser;
options { tokenVocab=JavaLexer; }

compilationUnit: packageDeclaration? importDeclaration* (typeDeclaration | moduleDeclaration)* EOF;
packageDeclaration: annotation* PACKAGE qualifiedName SEMI;
importDeclaration: IMPORT STATIC? qualifiedName (DOT MUL)? SEMI;
moduleDeclaration: OPEN? MODULE qualifiedName LBRACE moduleDirective* RBRACE;
moduleDirective: REQUIRES (STATIC|TRANSITIVE)* qualifiedName SEMI
 | (EXPORTS|OPENS) qualifiedName (TO qualifiedName (COMMA qualifiedName)*)? SEMI
 | USES qualifiedName SEMI | PROVIDES qualifiedName WITH qualifiedName (COMMA qualifiedName)* SEMI;
typeDeclaration: modifier* (classDeclaration|interfaceDeclaration|enumDeclaration|recordDeclaration) | SEMI;
classDeclaration: CLASS IDENTIFIER typeParameters? (EXTENDS typeType)? (IMPLEMENTS typeList)? (PERMITS typeList)? classBody;
interfaceDeclaration: INTERFACE IDENTIFIER typeParameters? (EXTENDS typeList)? (PERMITS typeList)? interfaceBody;
enumDeclaration: ENUM IDENTIFIER (IMPLEMENTS typeList)? LBRACE enumConstants? COMMA? classBodyDeclaration* RBRACE;
recordDeclaration: RECORD IDENTIFIER typeParameters? recordHeader (IMPLEMENTS typeList)? classBody;
recordHeader: LPAREN recordComponentList? RPAREN;
recordComponentList: recordComponent (COMMA recordComponent)*;
recordComponent: modifier* typeType ELLIPSIS? IDENTIFIER;
enumConstants: enumConstant (COMMA enumConstant)*;
enumConstant: annotation* IDENTIFIER arguments? classBody?;
classBody: LBRACE classBodyDeclaration* RBRACE;
interfaceBody: LBRACE interfaceBodyDeclaration* RBRACE;
classBodyDeclaration: SEMI | STATIC? block | modifier* memberDeclaration;
interfaceBodyDeclaration: modifier* interfaceMemberDeclaration | SEMI;
memberDeclaration: methodDeclaration | fieldDeclaration | constructorDeclaration | classDeclaration | interfaceDeclaration | enumDeclaration | recordDeclaration;
interfaceMemberDeclaration: methodDeclaration | fieldDeclaration | classDeclaration | interfaceDeclaration | enumDeclaration | recordDeclaration;
fieldDeclaration: typeType variableDeclarators SEMI;
methodDeclaration: typeTypeOrVoid IDENTIFIER typeParameters? formalParameters (LBRACK RBRACK)* (THROWS qualifiedNameList)? (block | SEMI);
constructorDeclaration: typeParameters? IDENTIFIER formalParameters (THROWS qualifiedNameList)? constructorBody;
constructorBody: LBRACE explicitConstructorInvocation? blockStatement* RBRACE;
explicitConstructorInvocation: (THIS|SUPER) arguments SEMI;
variableDeclarators: variableDeclarator (COMMA variableDeclarator)*;
variableDeclarator: variableDeclaratorId (ASSIGN variableInitializer)?;
variableDeclaratorId: IDENTIFIER (LBRACK RBRACK)*;
variableInitializer: expression | arrayInitializer;
arrayInitializer: LBRACE (variableInitializer (COMMA variableInitializer)* COMMA?)? RBRACE;
typeTypeOrVoid: typeType | VOID;
typeType: annotation* (primitiveType | classOrInterfaceType) (LBRACK RBRACK)*;
primitiveType: BOOLEAN|CHAR|BYTE|SHORT|INT|LONG|FLOAT|DOUBLE;
classOrInterfaceType: IDENTIFIER typeArguments? (DOT annotation* IDENTIFIER typeArguments?)*;
typeArguments: LT typeArgument (COMMA typeArgument)* GT;
typeArgument: typeType | QUESTION ((EXTENDS|SUPER) typeType)?;
typeParameters: LT typeParameter (COMMA typeParameter)* GT;
typeParameter: annotation* IDENTIFIER (EXTENDS typeType (BITAND typeType)*)?;
typeList: typeType (COMMA typeType)*;
qualifiedName: IDENTIFIER (DOT IDENTIFIER)*;
qualifiedNameList: qualifiedName (COMMA qualifiedName)*;
formalParameters: LPAREN (formalParameter (COMMA formalParameter)* (COMMA lastFormalParameter)? | lastFormalParameter)? RPAREN;
formalParameter: modifier* typeType variableDeclaratorId;
lastFormalParameter: modifier* typeType ELLIPSIS variableDeclaratorId;
modifier: annotation | PUBLIC|PROTECTED|PRIVATE|ABSTRACT|STATIC|FINAL|NATIVE|SYNCHRONIZED|TRANSIENT|VOLATILE|STRICTFP|DEFAULT;
annotation: AT qualifiedName (LPAREN (elementValuePairs | elementValue)? RPAREN)?;
elementValuePairs: elementValuePair (COMMA elementValuePair)*;
elementValuePair: IDENTIFIER ASSIGN elementValue;
elementValue: expression | annotation | arrayInitializer;
block: LBRACE blockStatement* RBRACE;
blockStatement: localVariableDeclaration SEMI | statement | typeDeclaration;
localVariableDeclaration: modifier* (VAR|typeType) variableDeclarators;
statement: block
 | IF parExpression statement (ELSE statement)?
 | FOR LPAREN forControl RPAREN statement
 | WHILE parExpression statement
 | DO statement WHILE parExpression SEMI
 | SWITCH parExpression LBRACE switchBlockStatementGroup* RBRACE
 | TRY resourceSpecification? block (CATCH LPAREN modifier* typeType IDENTIFIER RPAREN block)* (FINALLY block)?
 | SYNCHRONIZED parExpression block
 | RETURN expression? SEMI | THROW expression SEMI
 | BREAK IDENTIFIER? SEMI | CONTINUE IDENTIFIER? SEMI
 | ASSERT expression (COLON expression)? SEMI
 | IDENTIFIER COLON statement | expression SEMI | SEMI;
resourceSpecification: LPAREN resource (SEMI resource)* SEMI? RPAREN;
resource: modifier* typeType variableDeclaratorId ASSIGN expression;
forControl: enhancedForControl | forInit? SEMI expression? SEMI expressionList?;
enhancedForControl: modifier* typeType variableDeclaratorId COLON expression;
forInit: localVariableDeclaration | expressionList;
switchBlockStatementGroup: (CASE expressionList|DEFAULT) COLON blockStatement*;
parExpression: LPAREN expression RPAREN;
expressionList: expression (COMMA expression)*;
expression: lambdaExpression | assignmentExpression;
lambdaExpression: lambdaParameters ARROW (expression|block);
lambdaParameters: IDENTIFIER | LPAREN (formalParameter (COMMA formalParameter)*)? RPAREN;
assignmentExpression: conditionalExpression (assignmentOperator expression)?;
conditionalExpression: binaryExpression (QUESTION expression COLON expression)?;
binaryExpression: unaryExpression (binaryOperator unaryExpression)*;
binaryOperator: MUL|DIV|MOD|ADD|SUB|LSHIFT|RSHIFT|URSHIFT|LT|GT|LE|GE|INSTANCEOF|EQUAL|NOTEQUAL|BITAND|CARET|BITOR|AND|OR;
unaryExpression: (ADD|SUB|INC|DEC|BANG|TILDE) unaryExpression | postfixExpression;
postfixExpression: primary (DOT IDENTIFIER arguments? | arguments | LBRACK expression RBRACK | INC | DEC)*;
primary: literal | THIS | SUPER | IDENTIFIER | parExpression | NEW creator | arrayInitializer | classLiteral;
classLiteral: (typeType|VOID) DOT CLASS;
creator: typeType (arguments classBody? | arrayCreatorRest);
arrayCreatorRest: (LBRACK expression? RBRACK)+ (arrayInitializer)?;
arguments: LPAREN expressionList? RPAREN;
assignmentOperator: ASSIGN|ADD_ASSIGN|SUB_ASSIGN|MUL_ASSIGN|DIV_ASSIGN|AND_ASSIGN|OR_ASSIGN|XOR_ASSIGN|MOD_ASSIGN|LSHIFT_ASSIGN|RSHIFT_ASSIGN|URSHIFT_ASSIGN;
literal: INTEGER_LITERAL|FLOAT_LITERAL|HEX_FLOAT_LITERAL|CHAR_LITERAL|STRING_LITERAL|TEXT_BLOCK|TRUE|FALSE|NULL;
