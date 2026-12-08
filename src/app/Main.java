package app;

import AST.Program;
import antlr.ExampleLexer;
import antlr.ExampleParser;
import org.antlr.v4.runtime.CharStream;
import org.antlr.v4.runtime.CommonTokenStream;
import org.antlr.v4.runtime.tree.ParseTree;
import visitor.ExampleVisitor;

import java.io.IOException;

import static org.antlr.v4.runtime.CharStreams.fromFileName;

public class Main {
    public static void main(String[] args) throws IOException {
        String path= "Tests/test.txt";
        CharStream charStream=fromFileName(path);
        ExampleLexer lexer=new ExampleLexer(charStream);
        CommonTokenStream commonTokenStream=new CommonTokenStream(lexer);
        ExampleParser parser=new ExampleParser(commonTokenStream);
        ParseTree ast=parser.prog();
        ExampleVisitor visitor=new ExampleVisitor();
        Program program=(Program) visitor.visit(ast);
        System.out.println(program);
    }
}
