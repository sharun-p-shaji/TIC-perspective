# Overleaf / latexmk: when main.tex needs supplementary.aux (xr package), compile supplementary.tex first.
# Same recipe as Overleaf's documentation for cross-referencing with xr.
add_cus_dep( 'tex', 'aux', 0, 'makeexternaldocument' );
sub makeexternaldocument {
    if (!($root_filename eq $_[0])) {
        system( "latexmk -cd -pdf \"$_[0]\"" );
    }
}
