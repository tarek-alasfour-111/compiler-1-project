parser grammar HTMLParser;
options { tokenVocab=HTMLLexer; }
document: node* EOF;
node: element | TEXT | COMMENT | CDATA | DOCTYPE;
element: TAG_OPEN TAG_NAME attribute* (TAG_SLASH_CLOSE | TAG_CLOSE node* END_TAG_OPEN TAG_NAME TAG_CLOSE);
attribute: TAG_NAME (EQUALS (STRING|UNQUOTED_VALUE))?;
