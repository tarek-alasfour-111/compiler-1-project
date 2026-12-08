parser grammar SpringBootParser;
options { tokenVocab=JavaLexer; }

// Parses Spring-annotated type/method/field declarations while treating Java method bodies
// as balanced opaque blocks. Use JavaParser for the complete Java syntax tree.
springCompilationUnit: packageDeclaration? importDeclaration* springTopLevelDeclaration* EOF;
packageDeclaration: PACKAGE qualifiedName SEMI;
importDeclaration: IMPORT STATIC? qualifiedName (DOT MUL)? SEMI;
springTopLevelDeclaration: annotation* (springClassDeclaration | springInterfaceDeclaration | opaqueTypeDeclaration);
springClassDeclaration: modifier* CLASS IDENTIFIER typeHeader? springClassBody;
springInterfaceDeclaration: modifier* INTERFACE IDENTIFIER typeHeader? springClassBody;
opaqueTypeDeclaration: modifier* (ENUM|RECORD) IDENTIFIER balancedBody;
typeHeader: (LT headerTokens* GT)? headerTokens*;
springClassBody: LBRACE springClassMember* RBRACE;
springClassMember: annotation* modifier* (springMethodDeclaration | springFieldDeclaration | nestedType | opaqueMember | balancedBlock | SEMI);
springMethodDeclaration: typeTokens IDENTIFIER LPAREN parameterTokens? RPAREN throwsClause? (balancedBlock|SEMI);
springFieldDeclaration: typeTokens IDENTIFIER (ASSIGN expressionTokens)? SEMI;
nestedType: (CLASS|INTERFACE|ENUM|RECORD) IDENTIFIER headerTokens* balancedBody;
opaqueMember: headerTokens+ (SEMI | balancedBlock);
throwsClause: THROWS headerTokens+;
modifier: annotation | PUBLIC|PROTECTED|PRIVATE|ABSTRACT|STATIC|FINAL|NATIVE|SYNCHRONIZED|TRANSIENT|VOLATILE|STRICTFP|DEFAULT;
annotation: AT qualifiedName (LPAREN annotationTokens? RPAREN)?;
annotationTokens: annotationToken+;
annotationToken: ~(LPAREN|RPAREN|SEMI|LBRACE|RBRACE) | LPAREN annotationTokens? RPAREN;
qualifiedName: IDENTIFIER (DOT IDENTIFIER)*;
typeTokens: headerToken+;
parameterTokens: headerToken+;
expressionTokens: headerToken+;
headerTokens: headerToken+;
headerToken: ~(LBRACE|RBRACE|SEMI|LPAREN|RPAREN) | LPAREN parameterTokens? RPAREN;
balancedBody: LBRACE balancedToken* RBRACE;
balancedBlock: LBRACE balancedToken* RBRACE;
balancedToken: ~(LBRACE|RBRACE) | balancedBody;
