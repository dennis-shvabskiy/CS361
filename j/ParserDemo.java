public class ParserDemo {

	public static void main(String[] args) {

		// TODO COMPLETE
		// Change the path!
		TokenStream tStream = new TokenStream("C:\\\\Users\\\\Octop\\\\Documents\\\\cs361_Scanner\\\\prog1.jay");

		ConcreteSyntax cSyntax = new ConcreteSyntax(tStream);
		Program p = cSyntax.program();
		System.out.println(p.display());
		System.out.println("test");
	}

}