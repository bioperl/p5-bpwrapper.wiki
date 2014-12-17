Welcome to the bp-utils (**B**io**P**erl-based Sequence **Util**ities) wiki ! ([current bputils design](http://diverge.hunter.cuny.edu/labwiki/File:Seq-util.png))

# What is _bputils_? 
_bputils_ is a suite of Perl scripts that provide convenient command-line access to popular BioPerl methods. Designed as UNIX utilities, these tools aim to circumvent a constant need (and urge) to compose one-off BioPerl scripts for routine manipulations of sequences, alignments and trees.

The initial release of _bputils_ consists of four inter-connected utilities:
* **bioseq**: a wrapper of BioPerl class Bio::Seq (with additional methods)
* **bioaln**: a wrapper of Bio::SimpleAlign (which inherits Bio::Seq; with additional methods)
* **biopop**: a wrapper of Bio::PopGen (which can be converted from Bio::SimpleAlign; with additional methods)
* **biotree**: a wrapper of Bio::tree (with additional methods)

These utilities have been in development since Fall 2002 in Dr Weigang Qiu's lab at Hunter College of the City University of New York. We welcome and encourage all developers to contribute **ANY** BioPerl-based utilities to this repository.

***

# Other Unix utilities for genomics
* [http://www.bioperl.org/wiki/Bioperl_scripts BioPerl scripts] (This is probably where these utilities will eventually be housed)
* EMBOSS: [http://emboss.sourceforge.net/apps/ Official site]; [http://manuals.bioinformatics.ucr.edu/home/emboss a third-party manual]
* NEWICK Utilities: [http://cegg.unige.ch/newick_utils Official website]; [http://www.ncbi.nlm.nih.gov/pubmed/20472542 A publication]
