Welcome to the bp-utils wiki!

<span style="color: Seagreen;font-weight:bold;font-size:large;"><u>B</u>io<u>P</u>erl-based Sequence <u>Util</u>ities<span>
[[File:Seq-util.png|thumbnail|600px|right|'''Figure 1'''. Design and Methods of ''bputils'']]

==What is ''bputils''?==
''bputils'' is a suite of Perl scripts that provide convenient command-line access to popular BioPerl methods. Designed as UNIX utilities, these tools aim to circumvent a constant need (and urge) to compose one-off BioPerl scripts for routine manipulations of sequences, alignments and trees.

The initial release of ''bputils'' consists of four inter-connected utilities ('''Figure 1'''):
* '''bioseq''': a wrapper of BioPerl class Bio::Seq (with additional methods)
* '''bioaln''': a wrapper of Bio::SimpleAlign (which inherits Bio::Seq; with additional methods)
* '''biopop''': a wrapper of Bio::PopGen (which can be converted from Bio::SimpleAlign; with additional methods)
* '''biotree''': a wrapper of Bio::tree (with additional methods)

These utilities have been in development since 2002 in [[Main Page|the lab of Dr Weigang Qiu]] at Hunter College of the City University of New York. They are the main code base of the Qiu Lab, which specializes in microbial evolutionary genomics. They proved to be convenient, efficient, and popular among students and researchers passing through the lab. By releasing ''bioutils'' as an Open Source tool (perhaps as a part of bioperl distribution), we hope to (1) share our tools and (2) invite other developers to join the effort of making BioPerl more accessible.
----
==Other Unix utilities for genomics==
* [http://www.bioperl.org/wiki/Bioperl_scripts BioPerl scripts] (This is probably where these utilities will eventually be housed)
* EMBOSS: [http://emboss.sourceforge.net/apps/ Official site]; [http://manuals.bioinformatics.ucr.edu/home/emboss a third-party manual]
* NEWICK Utilities: [http://cegg.unige.ch/newick_utils Official website]; [http://www.ncbi.nlm.nih.gov/pubmed/20472542 A publication]
==Live Demos==
===Basic Usage===