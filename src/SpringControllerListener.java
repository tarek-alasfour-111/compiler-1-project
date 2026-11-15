// Generated from src/SpringController.g4 by ANTLR 4.13.2
import org.antlr.v4.runtime.tree.ParseTreeListener;

/**
 * This interface defines a complete listener for a parse tree produced by
 * {@link SpringControllerParser}.
 */
public interface SpringControllerListener extends ParseTreeListener {
	/**
	 * Enter a parse tree produced by {@link SpringControllerParser#compilationUnit}.
	 * @param ctx the parse tree
	 */
	void enterCompilationUnit(SpringControllerParser.CompilationUnitContext ctx);
	/**
	 * Exit a parse tree produced by {@link SpringControllerParser#compilationUnit}.
	 * @param ctx the parse tree
	 */
	void exitCompilationUnit(SpringControllerParser.CompilationUnitContext ctx);
	/**
	 * Enter a parse tree produced by {@link SpringControllerParser#packageDecl}.
	 * @param ctx the parse tree
	 */
	void enterPackageDecl(SpringControllerParser.PackageDeclContext ctx);
	/**
	 * Exit a parse tree produced by {@link SpringControllerParser#packageDecl}.
	 * @param ctx the parse tree
	 */
	void exitPackageDecl(SpringControllerParser.PackageDeclContext ctx);
	/**
	 * Enter a parse tree produced by {@link SpringControllerParser#importDecl}.
	 * @param ctx the parse tree
	 */
	void enterImportDecl(SpringControllerParser.ImportDeclContext ctx);
	/**
	 * Exit a parse tree produced by {@link SpringControllerParser#importDecl}.
	 * @param ctx the parse tree
	 */
	void exitImportDecl(SpringControllerParser.ImportDeclContext ctx);
	/**
	 * Enter a parse tree produced by {@link SpringControllerParser#qualifiedName}.
	 * @param ctx the parse tree
	 */
	void enterQualifiedName(SpringControllerParser.QualifiedNameContext ctx);
	/**
	 * Exit a parse tree produced by {@link SpringControllerParser#qualifiedName}.
	 * @param ctx the parse tree
	 */
	void exitQualifiedName(SpringControllerParser.QualifiedNameContext ctx);
	/**
	 * Enter a parse tree produced by {@link SpringControllerParser#classDecl}.
	 * @param ctx the parse tree
	 */
	void enterClassDecl(SpringControllerParser.ClassDeclContext ctx);
	/**
	 * Exit a parse tree produced by {@link SpringControllerParser#classDecl}.
	 * @param ctx the parse tree
	 */
	void exitClassDecl(SpringControllerParser.ClassDeclContext ctx);
	/**
	 * Enter a parse tree produced by {@link SpringControllerParser#classBody}.
	 * @param ctx the parse tree
	 */
	void enterClassBody(SpringControllerParser.ClassBodyContext ctx);
	/**
	 * Exit a parse tree produced by {@link SpringControllerParser#classBody}.
	 * @param ctx the parse tree
	 */
	void exitClassBody(SpringControllerParser.ClassBodyContext ctx);
	/**
	 * Enter a parse tree produced by {@link SpringControllerParser#fieldDecl}.
	 * @param ctx the parse tree
	 */
	void enterFieldDecl(SpringControllerParser.FieldDeclContext ctx);
	/**
	 * Exit a parse tree produced by {@link SpringControllerParser#fieldDecl}.
	 * @param ctx the parse tree
	 */
	void exitFieldDecl(SpringControllerParser.FieldDeclContext ctx);
	/**
	 * Enter a parse tree produced by {@link SpringControllerParser#methodDecl}.
	 * @param ctx the parse tree
	 */
	void enterMethodDecl(SpringControllerParser.MethodDeclContext ctx);
	/**
	 * Exit a parse tree produced by {@link SpringControllerParser#methodDecl}.
	 * @param ctx the parse tree
	 */
	void exitMethodDecl(SpringControllerParser.MethodDeclContext ctx);
	/**
	 * Enter a parse tree produced by {@link SpringControllerParser#paramList}.
	 * @param ctx the parse tree
	 */
	void enterParamList(SpringControllerParser.ParamListContext ctx);
	/**
	 * Exit a parse tree produced by {@link SpringControllerParser#paramList}.
	 * @param ctx the parse tree
	 */
	void exitParamList(SpringControllerParser.ParamListContext ctx);
	/**
	 * Enter a parse tree produced by {@link SpringControllerParser#param}.
	 * @param ctx the parse tree
	 */
	void enterParam(SpringControllerParser.ParamContext ctx);
	/**
	 * Exit a parse tree produced by {@link SpringControllerParser#param}.
	 * @param ctx the parse tree
	 */
	void exitParam(SpringControllerParser.ParamContext ctx);
	/**
	 * Enter a parse tree produced by {@link SpringControllerParser#statement}.
	 * @param ctx the parse tree
	 */
	void enterStatement(SpringControllerParser.StatementContext ctx);
	/**
	 * Exit a parse tree produced by {@link SpringControllerParser#statement}.
	 * @param ctx the parse tree
	 */
	void exitStatement(SpringControllerParser.StatementContext ctx);
	/**
	 * Enter a parse tree produced by {@link SpringControllerParser#modelAddAttribute}.
	 * @param ctx the parse tree
	 */
	void enterModelAddAttribute(SpringControllerParser.ModelAddAttributeContext ctx);
	/**
	 * Exit a parse tree produced by {@link SpringControllerParser#modelAddAttribute}.
	 * @param ctx the parse tree
	 */
	void exitModelAddAttribute(SpringControllerParser.ModelAddAttributeContext ctx);
	/**
	 * Enter a parse tree produced by {@link SpringControllerParser#returnStatement}.
	 * @param ctx the parse tree
	 */
	void enterReturnStatement(SpringControllerParser.ReturnStatementContext ctx);
	/**
	 * Exit a parse tree produced by {@link SpringControllerParser#returnStatement}.
	 * @param ctx the parse tree
	 */
	void exitReturnStatement(SpringControllerParser.ReturnStatementContext ctx);
	/**
	 * Enter a parse tree produced by {@link SpringControllerParser#variableDecl}.
	 * @param ctx the parse tree
	 */
	void enterVariableDecl(SpringControllerParser.VariableDeclContext ctx);
	/**
	 * Exit a parse tree produced by {@link SpringControllerParser#variableDecl}.
	 * @param ctx the parse tree
	 */
	void exitVariableDecl(SpringControllerParser.VariableDeclContext ctx);
	/**
	 * Enter a parse tree produced by {@link SpringControllerParser#methodCall}.
	 * @param ctx the parse tree
	 */
	void enterMethodCall(SpringControllerParser.MethodCallContext ctx);
	/**
	 * Exit a parse tree produced by {@link SpringControllerParser#methodCall}.
	 * @param ctx the parse tree
	 */
	void exitMethodCall(SpringControllerParser.MethodCallContext ctx);
	/**
	 * Enter a parse tree produced by {@link SpringControllerParser#argList}.
	 * @param ctx the parse tree
	 */
	void enterArgList(SpringControllerParser.ArgListContext ctx);
	/**
	 * Exit a parse tree produced by {@link SpringControllerParser#argList}.
	 * @param ctx the parse tree
	 */
	void exitArgList(SpringControllerParser.ArgListContext ctx);
	/**
	 * Enter a parse tree produced by {@link SpringControllerParser#expression}.
	 * @param ctx the parse tree
	 */
	void enterExpression(SpringControllerParser.ExpressionContext ctx);
	/**
	 * Exit a parse tree produced by {@link SpringControllerParser#expression}.
	 * @param ctx the parse tree
	 */
	void exitExpression(SpringControllerParser.ExpressionContext ctx);
	/**
	 * Enter a parse tree produced by {@link SpringControllerParser#annotation}.
	 * @param ctx the parse tree
	 */
	void enterAnnotation(SpringControllerParser.AnnotationContext ctx);
	/**
	 * Exit a parse tree produced by {@link SpringControllerParser#annotation}.
	 * @param ctx the parse tree
	 */
	void exitAnnotation(SpringControllerParser.AnnotationContext ctx);
	/**
	 * Enter a parse tree produced by {@link SpringControllerParser#annotationArgs}.
	 * @param ctx the parse tree
	 */
	void enterAnnotationArgs(SpringControllerParser.AnnotationArgsContext ctx);
	/**
	 * Exit a parse tree produced by {@link SpringControllerParser#annotationArgs}.
	 * @param ctx the parse tree
	 */
	void exitAnnotationArgs(SpringControllerParser.AnnotationArgsContext ctx);
	/**
	 * Enter a parse tree produced by {@link SpringControllerParser#type}.
	 * @param ctx the parse tree
	 */
	void enterType(SpringControllerParser.TypeContext ctx);
	/**
	 * Exit a parse tree produced by {@link SpringControllerParser#type}.
	 * @param ctx the parse tree
	 */
	void exitType(SpringControllerParser.TypeContext ctx);
	/**
	 * Enter a parse tree produced by {@link SpringControllerParser#modifier}.
	 * @param ctx the parse tree
	 */
	void enterModifier(SpringControllerParser.ModifierContext ctx);
	/**
	 * Exit a parse tree produced by {@link SpringControllerParser#modifier}.
	 * @param ctx the parse tree
	 */
	void exitModifier(SpringControllerParser.ModifierContext ctx);
}