{smcl}
{* *! version 2.1.7 27dec2026 Eric A. Booth and Elizabeth Teas}{...}
{vieweralsosee "[P] file" "help file"}{...}
{vieweralsosee "[D] copy" "help copy"}{...}
{viewerjumpto "Syntax"            "projectbuilder##syntax"}{...}
{viewerjumpto "Quick start"       "projectbuilder##quickstart"}{...}
{viewerjumpto "Description"       "projectbuilder##description"}{...}
{viewerjumpto "Options"           "projectbuilder##options"}{...}
{viewerjumpto "Workflow A"        "projectbuilder##wfA"}{...}
{viewerjumpto "Workflow B"        "projectbuilder##wfB"}{...}
{viewerjumpto "Optional dependencies" "projectbuilder##deps"}{...}
{viewerjumpto "Subcommands"       "projectbuilder##subcommands"}{...}
{viewerjumpto "What gets built"   "projectbuilder##scaffold"}{...}
{viewerjumpto "Platform notes"    "projectbuilder##platform"}{...}
{viewerjumpto "Recorded metadata" "projectbuilder##meta"}{...}
{viewerjumpto "Your data in memory" "projectbuilder##memory"}{...}
{viewerjumpto "Characters in option values" "projectbuilder##chars"}{...}
{viewerjumpto "Try it now"        "projectbuilder##tryit"}{...}
{viewerjumpto "Examples"          "projectbuilder##examples"}{...}
{viewerjumpto "Stored results"    "projectbuilder##results"}{...}
{viewerjumpto "Authors"           "projectbuilder##author"}{...}
{hline}
{pstd}help for {hi:projectbuilder}{p_end}
{hline}

{title:Title}

{p 4 8 2}
{bf:projectbuilder} {hline 2} create the folders and numbered do-files for a
data-analysis project, then optionally copy in data, convert it, combine it
into one analytic file, and build a documentation page.{p_end}


{marker syntax}{...}
{title:Syntax}

{p 8 17 2}
{cmd:projectbuilder} {it:Source}[{cmd:/}{it:Subsource}] [{cmd:,} {it:options}]

{p 8 17 2}
{cmd:projectbuilder} {cmd:sitebuild} [{cmd:,} {opt path(folder)} {opt title(text)}]

{p 8 17 2}
{cmd:projectbuilder} {cmd:check}

{pstd}
{it:Source}[{cmd:/}{it:Subsource}] is one token. Enclose it in quotation marks
if it contains a space; an unquoted second word is rejected with error 198.
Leading and trailing spaces are trimmed, and interior ones are kept in the
folder name and in {cmd:r(project)}. On macOS and Windows, where the filesystem
ignores case, a name that differs from an existing project only in case is the
same project, so without {opt rebuild} the command stops with error 602.
{cmd:sitebuild} and {cmd:check} are reserved words and cannot be project
names.{p_end}

{synoptset 27 tabbed}{...}
{synopthdr}
{synoptline}
{synopt:{opt path(string)}}base directory, created if its parent exists; default is the current directory{p_end}
{synopt:{opt des:cription(string)}}one-line description of the project{p_end}
{synopt:{opt url(string)}}source URL; recorded, and fetched now if reachable{p_end}
{synopt:{opt data(string)}}one local file, or one folder, to copy into {cmd:01_raw/} now, then convert and combine{p_end}
{synopt:{opt topic(string)}}free-text topic tag(s){p_end}
{synopt:{opt pub:licfacing(string)}}must be {cmd:yes}, {cmd:no}, or {cmd:unsure}{p_end}
{synopt:{opt time:line(string)}}refresh cadence (for example, {cmd:monthly}){p_end}
{synopt:{opt other:notes(string)}}free-text caveats or provenance{p_end}
{synopt:{opt out:comes(string)}}up to 10 outcome variable names for the profiler; recorded, not validated{p_end}
{synopt:{opt ov:er(string)}}up to 10 by-variable names for the profiler; recorded, not validated{p_end}
{synopt:{opt desc:save}}write a codebook-export call into {cmd:300_labels.do}, to run when you run that file{p_end}
{synopt:{opt rebuild}}refresh an existing project (re-ingest, re-document){p_end}
{synopt:{opt replace}}with {cmd:rebuild}, also overwrite edited code files{p_end}
{synopt:{opt builddocs}}render the documentation with {cmd:webdoc2} if installed{p_end}
{synopt:{opt noauto:convert}}skip the automatic convert/combine pass{p_end}
{synoptline}

{pstd}
All options are optional, but the project name is required:
{cmd:projectbuilder} with no name stops with "source[/subsource] required".
Each option may be given at most once; repeating one raises Stata's "option ...
not allowed". {cmd:des()} abbreviates {opt description()}, but a bare
{cmd:desc} abbreviates {opt descsave}.{p_end}

{pstd}
The convert-and-combine step named on the {opt data()} row needs
{cmd:convertanything} and {cmd:combineall}, which are optional and not
installed by default. Without them you still get the folders, the do-files, and
the documentation. See
{help projectbuilder##deps:Optional dependencies}.{p_end}


{marker quickstart}{...}
{title:Quick start}

{pstd}
If the data has not arrived yet, create the project now:{p_end}
{cmd}{...}
        . projectbuilder MyProject, description("What this project is for")
{txt}{...}

{pstd}If you already have the files, name the folder that contains them, and
they are copied in by the same call:{p_end}
{cmd}{...}
        . projectbuilder MyProject, data("the_folder_the_files_are_in") ///
              description("What this project is for")
{txt}{...}

{pstd}
Use one or the other. The second call would stop with error 602, because
{cmd:MyProject} already exists. For every later data refresh, type:{p_end}
{cmd}{...}
        . projectbuilder MyProject, rebuild
{txt}{...}

{pstd}
The folder is created under the current directory unless you name another in
{opt path()}. A call without {opt rebuild} never overwrites an existing
project, and the dataset in memory is not changed. For a worked example that
you can click through in the Viewer, see
{help projectbuilder##tryit:Try it now}.{p_end}


{marker description}{...}
{title:Description}

{pstd}
{cmd:projectbuilder} creates a project folder under the current working
directory (or under {opt path()}) with a set of numbered do-files and folders
for raw data, analytic data, output, and documentation. It writes the files
itself with {help file:file write}, uses no template folder and no shell
commands, and behaves the same on macOS, Windows, and Linux.{p_end}

{pstd}
In Workflow A the data already exists. You name a local file or folder in
{opt data()}, a source address in {opt url()}, or both, and
{cmd:projectbuilder} copies the files in, converts them, combines them into one
analytic file, and builds the documentation. In Workflow B you create the
project first and add data later, then run the command again with {opt rebuild}
for each refresh. Both are shown below.{p_end}

{pstd}
A call without {opt rebuild} on a folder that already exists stops with error
602, so {cmd:projectbuilder} never overwrites an existing project. Use
{opt rebuild} to work on an existing project. A {opt rebuild} keeps any do-file
in {cmd:_code/}, and {cmd:index.do} and {cmd:_runall.do} in
{cmd:_documentation/}, if you have edited it, unless you also give
{opt replace}. The other documentation pages are regenerated on every
{opt rebuild}. The dataset in memory is not changed; see
{help projectbuilder##memory:Your data in memory}.{p_end}


{marker options}{...}
{title:Options}

{phang}
{opt path(string)} sets the base directory under which the project folder is
created. The default is the current working directory. The project is created
at {it:path}{cmd:/}{it:Source} (or
{it:path}{cmd:/}{it:Source}{cmd:/}{it:Subsource}). A relative path is resolved
against the current directory, so {cmd:r(path)} and the {cmd:$root} written
into {cmd:000_control.do} are always absolute. The base itself is created if
its own parent already exists. If neither level of {cmd:path("new/deeper")}
exists, the command stops with error 601.{p_end}

{pmore}
A leading {cmd:~} ({cmd:~} alone, {cmd:~/}, or {cmd:~\}) means your home
folder: {cmd:HOME}, or on Windows {cmd:USERPROFILE} (then
{cmd:HOMEDRIVE}+{cmd:HOMEPATH}). The same is true for {cmd:data()} and for
{cmd:projectbuilder sitebuild, path()}.{p_end}

{phang}
{opt description(string)} is a one-line description of the project. It is
written into the documentation and into the header of
{cmd:_code/000_control.do}.{p_end}

{phang}
{opt url(string)} records a source URL. The fetch is written into
{cmd:100_data_download.do} so that it is reproducible. It is attempted once
when the project is created and again on every {opt rebuild}. If the address is
reachable, the file is saved in {cmd:01_raw/}. If it is not, a file fetched
earlier stays as it is. If the fetched file differs from the one already there,
the earlier file is first copied to {cmd:01_raw/_archive/}, with the date and
time in its name.{p_end}

{phang}
{opt data(string)} names one local file, or one folder of files, to copy into
{cmd:01_raw/} now. The automatic convert/combine pass then runs unless
{opt noautoconvert} is given. The option takes a single path: wildcards are not
expanded and a space-separated list is not split, so {cmd:data("*.csv")} looks
for a file literally named {cmd:*.csv} and prints a message that it does not
exist. Name the folder instead. A relative path is read from the current
directory.{p_end}

{pmore}
Only files directly in the folder are copied. If it has subfolders, a note
gives their number. When {cmd:01_raw/} already has a different file of the same
name, that file is first copied to {cmd:01_raw/_archive/}, with the date and
time in its name, and then replaced.{p_end}

{phang}
{opt topic(string)}, {opt publicfacing(string)}, {opt timeline(string)}, and
{opt othernotes(string)} are metadata written into the documentation.
{opt publicfacing()} must be {cmd:yes}, {cmd:no}, {cmd:unsure}, or empty. Case
does not matter, and surrounding spaces are trimmed.{p_end}

{phang}
{opt outcomes(string)} and {opt over(string)} fill in the suggested locals in
{cmd:400_data_profiler.do}. Each is limited to 10 items, with a note when the
list is trimmed. Both are recorded as strings and not validated as varlists,
because the analytic file usually does not exist when the project is created.
Names are written verbatim, so abbreviations and wildcards such as {cmd:pri*}
are recorded but never expanded. Names that turn out not to exist are not an
error: the generated profiler tests each name with
{helpb confirm:confirm variable} and skips the ones the analytic file does not
have.{p_end}

{phang}
{opt descsave} writes a codebook-export call (with {cmd:descsave} from SSC)
into {cmd:300_labels.do}. Nothing is exported when the project is created. The
codebook appears in {cmd:_documentation/} when you run {cmd:300_labels.do}, as
{it:project}{cmd:_codebook.dta} (the file that {cmd:descsave} makes, with one
observation per variable) and {it:project}{cmd:_codebook.xlsx}, exported from
it with Stata's own {helpb export_excel:export excel} so that it can be read
without Stata. The block runs under {helpb preserve}, so running
{cmd:300_labels.do} leaves the analytic file loaded as before. The option is
recorded, so a later {opt rebuild} keeps it. Its shortest abbreviation is
{cmd:desc}; {cmd:des()} is {opt description()}.{p_end}

{phang}
{opt rebuild} refreshes an existing project: it runs the convert/combine pass
over {cmd:01_raw/} again and regenerates the documentation. Use it for every
data refresh.{p_end}

{pmore}
The analytic file is built again from the raw files, so changes saved in it,
such as the labels from {cmd:300_labels.do}, are not in the new one.
{cmd:projectbuilder} first copies the previous analytic file to
{cmd:02_cleaned/_archive/}, with the date and time in its name, and stores the
path in {cmd:r(backup)}. If the copy cannot be made, the analytic file is not
replaced. Run {cmd:300_labels.do} and the later steps again after a
{opt rebuild}. Copies are never deleted, so remove old ones when you no longer
need them.{p_end}

{pmore}
Metadata recorded earlier is kept when you type only {opt rebuild}; see
{help projectbuilder##meta:Recorded metadata} below.{p_end}

{pmore}
If the project does not exist yet, {opt rebuild} is not an error. It creates
the project and prints a message that it did. You can therefore use
{opt rebuild} in a scheduled script, but a mistyped name with {opt rebuild}
creates a second, empty project and gives no error. Check {cmd:r(rebuilt)},
which is {cmd:1} only when an existing project was refreshed.{p_end}

{phang}
{opt replace} has an effect only with {opt rebuild}: it allows the numbered
do-files, {cmd:_documentation/index.do}, and {cmd:_documentation/_runall.do} to
be overwritten. Without it, a {opt rebuild} does not change your edited
do-files. An option that changes what a do-file should contain, such as
{opt descsave} or a new {opt outcomes()}, therefore has no visible effect with
{opt rebuild} alone. Add {opt replace} to write those options into the do-files
in {cmd:_code/}. The other documentation pages are not guarded and are updated
either way.{p_end}

{phang}
{opt builddocs} renders {cmd:_documentation/website/index.html} with
{cmd:webdoc2} if it is installed. Documentation is always built, with or
without this option, which changes only how the page looks. The render needs
nothing beyond {cmd:webdoc2} itself: {cmd:projectbuilder} writes
{cmd:header_fallback.html} into every project, and the render uses it when
{cmd:webdoc2}'s own themed header is not installed. The render runs
{cmd:_documentation/_runall.do} quietly, and {cmd:projectbuilder} prints
whether it finished. If the render fails, the built-in {cmd:index.html} is kept
and the run still succeeds.{p_end}

{phang}
{opt noautoconvert} skips the automatic {cmd:convertanything} and
{cmd:combineall} pass. The calls are still written into
{cmd:200_data_management.do}, so you can run them yourself.{p_end}


{marker wfA}{...}
{title:Workflow A: the data already exists (local files or a source URL)}

{pstd}
You have a folder of CSV or Excel files on disk (or a public download URL), and
you want to create a project from them with one command.{p_end}

{pstd}
{bf:Step 1.} Put the files in a folder. To follow along here, make one:{p_end}

{cmd}{...}
        . mkdir "budget_drop"
        . sysuse auto, clear
        . export delimited using "budget_drop/budgets_fy24.csv", replace
        . export delimited using "budget_drop/budgets_fy25.csv", replace
{txt}{...}

{pstd}
{bf:Step 2.} Create the project and copy in the files with one call. Name that
folder in {opt data()} (or the source in {opt url()}, or both). Run the command
from the directory that should contain the new project folder, or name that
directory in {opt path()}:{p_end}

{cmd}{...}
        . projectbuilder CountyBudgets,                                  ///
              data("budget_drop")                                        ///
              description("County budget CSVs, one row per dept per FY") ///
              topic("local government, budgets") publicfacing(unsure)    ///
              timeline("annual") outcomes(total_budget) over(year dept)  ///
              descsave
{txt}{...}

{pstd}
{opt data()} is read relative to the current directory unless you give a full
path. If it does not exist, {cmd:projectbuilder} prints a message in red and
still creates the project, so an empty {cmd:01_raw/} after this step means that
the path was wrong.{p_end}

{pstd}
The command copies every file from {cmd:budget_drop/} into
{cmd:CountyBudgets/01_raw/} and writes the documentation page. (If a source is
online, add {cmd:url("https://.../data.csv")}. It is fetched now, and the fetch
is recorded in {cmd:100_data_download.do}.){p_end}

{pstd}
The rest of the run depends on two optional packages, and neither is installed
by default. Check with {cmd:which convertanything} and {cmd:which combineall}
before you read the output. With {cmd:convertanything} installed,
{cmd:projectbuilder} converts {cmd:01_raw/} into {cmd:01_raw/_converted/}. With
{cmd:combineall} also installed, it appends the converted files into
{cmd:02_cleaned/CountyBudgets_analytic.dta}. Without them you get the folders,
the do-files, and the documentation, and the run prints what it skipped and how
to install it. See {help projectbuilder##deps:Optional dependencies}.{p_end}

{pstd}
{bf:Step 3.} Open {cmd:_code/000_control.do} and run it to set the path
globals. Then check whether {cmd:02_cleaned/CountyBudgets_analytic.dta} exists,
because the later do-files read it. The "Next steps" block printed at the end
of Step 2 also shows whether it does. If the file exists, continue with
{cmd:300_labels.do} and the do-files after it. If it does not,
{cmd:convertanything} or {cmd:combineall} was missing, and the run printed the
install command for whichever one it could not find. Install them and rerun
with {opt rebuild}, or run {cmd:200_data_management.do} yourself. If you skip
this check and the file is missing, {cmd:300_labels.do} stops with error 601 on
its opening {cmd:use}.{p_end}


{marker wfB}{...}
{title:Workflow B: the data comes later}

{pstd}
You want the project folders now, before the data has arrived.{p_end}

{pstd}
{bf:Step 1.} Create the project with no {opt data()} and no {opt url()}. You
get all the folders and do-files, an empty {cmd:01_raw/}, and printed next
steps:{p_end}

{cmd}{...}
        . projectbuilder VendorFeed, description("Monthly vendor extract")
{txt}{...}

{pstd}
{bf:Step 2.} When the files arrive, put them in
{cmd:VendorFeed/01_raw/}.{p_end}

{pstd}
{bf:Step 3.} Rerun with {opt rebuild}. {cmd:projectbuilder} detects the new
files, runs the convert/combine pass again, and regenerates the
documentation:{p_end}

{cmd}{...}
        . projectbuilder VendorFeed, rebuild
{txt}{...}

{pstd}
Do the same for each later refresh. A {opt rebuild} does not overwrite a
do-file you have edited in {cmd:_code/} unless you add {opt replace}, and it
keeps the description, topic, and other metadata that you recorded when you
created the project.{p_end}


{marker deps}{...}
{title:Optional dependencies}

{pstd}
{cmd:projectbuilder} does not require any other package. The packages below add
features when they are installed, and {cmd:projectbuilder} looks for each one
with {help capture:capture which}. If a package is missing, the generated
do-file still contains the call as a working example, and the step is
skipped.{p_end}

{pstd}
{cmd:convertanything}, {cmd:combineall}, and {cmd:webdoc2} are used while
{cmd:projectbuilder} runs, so a missing one is named on screen with its install
command. {cmd:descsave} and {cmd:srctag}/{cmd:srcfind} are used later, when you
run {cmd:300_labels.do}, so their notes are written in that file and appear
only when you run it.{p_end}

{p2colset 8 26 28 2}{...}
{p2col:{bf:convertanything}}bulk-convert mixed formats in {cmd:01_raw/} to {cmd:.dta} in {cmd:01_raw/_converted/} (SSC: {cmd:ssc install convertanything}){p_end}
{p2col:{bf:combineall}}append or merge the converted files into the analytic file (SSC: {cmd:ssc install combineall}){p_end}
{p2col:{bf:descsave}}write a codebook (.dta plus .xlsx) from {cmd:300_labels.do} (SSC: {cmd:ssc install descsave}){p_end}
{p2col:{bf:srctag} / {bf:srcfind}}tag and search each variable's source lineage (SSC: {cmd:ssc install srctag}){p_end}
{p2col:{bf:datadictionary}}codebook workbook that includes srctag's tags; run it yourself after tagging (SSC: {cmd:ssc install datadictionary}){p_end}
{p2col:{bf:webdoc2}}render a more detailed {cmd:index.html} (author's GitHub; needs {cmd:ssc install webdoc}, and see the note below){p_end}
{p2colreset}{...}

{pstd}
You do not need to set up a header for {cmd:webdoc2}. On every run,
{cmd:projectbuilder} writes a header file, {cmd:header_fallback.html}, into the
project's {cmd:_documentation/}. When {cmd:webdoc2}'s own themed
{cmd:header.html} is installed (on the adopath, or in {cmd:_documentation/}),
the render uses that instead. The fallback is self-contained (no CDN links), so
the page displays correctly offline and inside networks that block external
fetches. The fallback header and the {cmd:sitebuild} catalog page use fixed
heading colors (navy {cmd:#1b2d55}, with an orange {cmd:#d44500} rule in the
fallback header), which affect only the look of the page. For your own colors,
put your own {cmd:header.html} in {cmd:_documentation/}. To install
{cmd:webdoc2}:{p_end}

{cmd}{...}
        . ssc install webdoc
        . net install webdoc2, from("https://raw.githubusercontent.com/ericabooth/webdoc2-stata-public/main/") replace
{txt}{...}

{pstd}
Put only data files in {cmd:01_raw/}, and put documentation in
{cmd:_documentation/}. The automatic pass sends every file it finds in
{cmd:01_raw/} to {cmd:convertanything}, which reads delimited text by
extension. A {cmd:README.txt} or a notes file next to the data is therefore
read as a dataset and appended into the analytic file, and a
{cmd:.pdf} or a file with no extension is skipped without comment. Two files
whose names differ only by extension, such as {cmd:report.csv} and
{cmd:report.xlsx}, become {cmd:report_csv.dta} and {cmd:report_xlsx.dta}, and
both are appended. When the converted count is below the raw count,
{cmd:projectbuilder} prints a note. A script can compare {cmd:r(nraw)} and
{cmd:r(nconverted)}.{p_end}

{pstd}
A {cmd:.dta} file that an earlier run left in {cmd:01_raw/_converted/} is also
appended, so {cmd:projectbuilder} names each one. Delete those that you do not
want. Files in a subfolder of {cmd:01_raw/} are converted but are not in the
analytic file, and {cmd:projectbuilder} prints a message about them. Put every
file that belongs in the analytic file directly in {cmd:01_raw/}.{p_end}

{pstd}
A variable should have the same type in all raw files. If it is text in one
converted file and numeric in another, {cmd:combineall} keeps one type and leaves
the values from the other files missing. {cmd:projectbuilder} prints the names of
such variables in red before the append.{p_end}

{pstd}
The analytic file is a plain append of the converted files and contains no
column that records which raw file each row came from. If you need one, add
{cmd:fileid(srcfile)} to the {cmd:combineall} call in
{cmd:200_data_management.do} and run that file. {cmd:srcfile} then has the name
of the converted file each row came from. Run the file again after a
{opt rebuild}, which repeats the plain append without that column. For
variables, {cmd:srctag} records where each one came from.{p_end}

{pstd}
The main step in {cmd:200_data_management.do} converts and then combines:
{cmd:convertanything} turns every raw file into a cleaned {cmd:.dta}, and
{cmd:combineall} with {cmd:cmethod(append)} stacks those into one analytic
file. When {cmd:webdoc2} is not installed, {cmd:projectbuilder} writes a plain
but complete {cmd:index.html} and {cmd:Readme.md} directly, so the project
always has documentation.{p_end}


{marker subcommands}{...}
{title:Subcommands}

{pstd}
{cmd:projectbuilder sitebuild} writes a catalog page for a folder of projects.
It scans a base directory ({opt path()}; default the current one) for project
folders (any folder that contains {cmd:_documentation/_project_meta.txt}) and
writes {cmd:projects_index.html} and {cmd:projects_index.md} there. The page
has each project's name, description, topic, creation date, public-facing flag,
and a link to its documentation site. {opt title()} names the page (default
"Project catalog"). Rerun it after any project changes. It replaces the catalog
that it wrote before, and stops with error 602 if a file with one of those
names came from somewhere else. It stores {cmd:r(nprojects)} and
{cmd:r(catalog)}.{p_end}

{pstd}
A first-level folder without the metadata file is searched one level down, so a
project made with the {it:source}/{it:subsource} form
({cmd:projectbuilder Agency/Extract}) is cataloged as {cmd:Agency/Extract}.
Folders with no metadata at either level are skipped:{p_end}

{cmd}{...}
        . projectbuilder sitebuild, path("~/projects") title("Team portfolio")
{txt}{...}

{pstd}
{cmd:projectbuilder check} prints one table of the optional packages. It shows
whether each is installed, what it adds, and a clickable install command. A run
and the generated do-files print the same install hints at separate points. The
command stores the missing names in {cmd:r(missing)} and their count in
{cmd:r(nmissing)}, so a setup script can use them:{p_end}

{cmd}{...}
        . projectbuilder check
        . if r(nmissing) > 0 di as err "companions missing: `r(missing)'"
{txt}{...}


{marker scaffold}{...}
{title:What gets built}

{pstd}
After {cmd:projectbuilder MyProject} you have:{p_end}

{cmd}{...}
        MyProject/
        +-- 01_raw/                raw source files (write-once)
        |   +-- _archive/
        |   +-- _converted/        convertanything output (.dta per raw file)
        +-- 02_cleaned/            <project>_analytic.dta is saved here
        |   +-- _archive/          earlier analytic files, copied by rebuild
        +-- 03_output/             logs, tables, exhibits
        |   +-- _archive/
        +-- _code/
        |   +-- 000_control.do     every path in one place; run-all block
        |   +-- 100_data_download.do
        |   +-- 200_data_management.do   convertanything -> combineall
        |   +-- 300_labels.do
        |   +-- 400_data_profiler.do
        |   +-- 500_aggregation.do
        |   +-- 600_analysis.do
        |   +-- _archive/
        +-- _documentation/
        |   +-- index.do             webdoc2 source
        |   +-- _runall.do           renders website/index.html
        |   +-- _project_meta.txt    recorded metadata, read back on rebuild
        |   +-- header_fallback.html self-contained render header (derived)
        |   +-- run_log.txt          per-stage runtimes (written by run_all)
        |   +-- Readme.md
        |   +-- website/index.html
        |   +-- _archive/
        +-- _archive/
{txt}{...}

{pstd}
{cmd:projectbuilder} writes to the {cmd:_archive/} folders only when it is
about to replace a file of yours. Otherwise they are for your own use. The
previous analytic file goes to {cmd:02_cleaned/_archive/}, a raw file that
{opt data()} or {opt url()} replaces goes to {cmd:01_raw/_archive/}, and a
{cmd:Readme.md} or {cmd:website/index.html} that you had in a folder that
{cmd:projectbuilder} did not make goes to {cmd:_documentation/_archive/}. No
copy is kept of a do-file that {opt replace} overwrites, of the analytic file
when you run {cmd:200_data_management.do} yourself, or of a raw file when you
run {cmd:100_data_download.do} yourself. Move anything you want to keep before
running {opt replace}, or keep {cmd:_code/} under version control.{p_end}

{pstd}
{cmd:000_control.do} sets the language version and sets {cmd:$root} to the
absolute path of the new folder (one loudly commented line, which you edit if
the project moves). It derives {cmd:$raw}, {cmd:$converted}, {cmd:$cleaned},
{cmd:$output}, {cmd:$code}, and {cmd:$docs} from {cmd:$root}, and it ends with
a run-all block for the numbered do-files. The run-all block times each stage
and appends one dated line per stage to {cmd:_documentation/run_log.txt}. If a
stage fails, its return code is logged, the log file is closed, and the run
stops with that error.{p_end}

{pstd}
The version line is {cmd:version 16.0}, the oldest release this package
supports, even when a newer Stata wrote the file. A line such as
{cmd:version 19.5} is rejected by every earlier installation, so the control
file would not run for a teammate on Stata 16 through 19. Raise it by hand if
the project needs newer syntax.{p_end}


{marker meta}{...}
{title:Recorded metadata}

{pstd}
{cmd:projectbuilder} writes {opt description()}, {opt url()}, {opt topic()},
{opt publicfacing()}, {opt timeline()}, {opt othernotes()}, {opt outcomes()},
{opt over()}, {opt descsave}, and the creation date into
{cmd:_documentation/_project_meta.txt}, one {cmd:key=value} per line. On any
later call, each value the call does not supply is read back from that file. If
you type only {cmd:projectbuilder MyProject, rebuild}, the description and
topic you gave when you created the project stay as they were, and
{opt rebuild} {opt replace} rewrites {cmd:400_data_profiler.do} with the
recorded {opt outcomes()} and {opt over()} names.{p_end}

{pstd}
A non-empty option on the current call always replaces the recorded value, so
use {cmd:rebuild description("...")} to change one. An empty option is treated
as not supplied: {cmd:rebuild topic("")} does not clear the topic, but reads
the recorded one again. To clear a value, delete it from
{cmd:_project_meta.txt}, which is a plain text file that you can edit. Each run
writes the file again with only the keys listed above, so comments and other
lines that you add to it are not kept.{p_end}

{pstd}
The same file also contains one {cmd:rawsig=} line per raw file with the file's
{helpb checksum}, recorded on every run. On a {opt rebuild},
{cmd:projectbuilder} compares the raw files with the record of the last run.
When that run recorded any raw files, it prints how many are new, changed, and
unchanged, and names the changed ones, so you can see when a refresh has
replaced a file with a different one. The lines are regenerated on each run,
and you do not need to edit them.{p_end}

{pstd}
The {cmd:Created} row of the documentation is the date the project was first
created. It is stored in the same file, and a rebuild does not change it. The
date and time of the current build appear in the footer line of
{cmd:index.html} and {cmd:Readme.md}. That footer is the only line a rebuild is
expected to change when nothing else about the project has changed.{p_end}

{pstd}
{cmd:_documentation/index.do} is guarded like the numbered do-files: a
{opt rebuild} without {opt replace} leaves it as written, because you may have
edited it. {cmd:website/index.html} and {cmd:Readme.md} are rewritten on every
call. All of them use the same recorded metadata, so they agree after a
{opt rebuild} with no other options.{p_end}

{pstd}
They do not agree after you change a value on a refresh. For example,
{cmd:rebuild topic("procurement")} rewrites {cmd:index.html} and
{cmd:Readme.md} with the new topic, but the guarded {cmd:index.do} still has
the old one. Add {opt replace} to update {cmd:index.do}, or edit it directly.
An edit to {cmd:index.do} appears in {cmd:index.html} only when {opt builddocs}
renders it with {cmd:webdoc2}, and an edit to the generated {cmd:index.html} is
overwritten by the next call.{p_end}


{marker platform}{...}
{title:Platform notes}

{pstd}
{cmd:projectbuilder} makes no shell call on any platform. Every folder,
do-file, and page is made with Stata's own {helpb mkdir}, {helpb copy}, and
{help file:file write}, and directory existence is tested with Mata's
{bf:direxists()}. The command therefore behaves the same on Windows, macOS, and
Linux, including headless Linux servers running batch jobs.{p_end}

{pstd}
You can type paths with forward slashes everywhere, because Stata accepts them
on Windows too, and the generated files use them throughout. A Windows drive
letter ({cmd:C:...}) and a UNC-style lead are recognized as absolute in
{opt path()}. On macOS and Windows the filesystem ignores case, so project
names that differ only in case are the same project (see the note on error 602
under Syntax). On Linux they are distinct. The raw-file change report uses
Stata's built-in {helpb checksum}, which is platform-independent, so a project
moved to another operating system reports its raw files as unchanged when they
have not changed.{p_end}


{marker memory}{...}
{title:Your data in memory}

{pstd}
{cmd:projectbuilder} does not change the dataset in memory, so you can create
or refresh a project in the middle of an analysis session. The automatic pass
does load data ({cmd:convertanything} runs with {cmd:clear}, and
{cmd:combineall} does its own {cmd:use} and {cmd:save}), so the command runs
that pass, and the {opt builddocs} render, under {helpb preserve}.{p_end}

{pstd}
Nothing you have in memory is written into the project. The analytic file is
built only from files on disk: the data files directly in {cmd:01_raw/} and
any {cmd:.dta} files already in {cmd:01_raw/_converted/}. Because {helpb preserve}
writes a temporary copy, a {opt rebuild} while a very large dataset is loaded
writes that dataset to disk and reads it back. {opt noautoconvert} skips the
pass and its {cmd:preserve}.{p_end}


{marker chars}{...}
{title:Characters in option values}

{pstd}
The free-text options are written into do-files and documentation pages, so
these characters need care.{p_end}

{phang}
A backtick is rejected, with an error naming the option, because it opens a
macro reference that Stata cannot close. The check runs before any folder is
made. Type an apostrophe instead. A file in {opt data()} or {cmd:01_raw/} with
a backtick in its name also stops the command before anything is written, so
rename the file.{p_end}

{phang}
A dollar sign starts a global macro, which Stata expands while it parses the
command line, so {cmd:description("costs $M per year")} reaches
{cmd:projectbuilder} with the {cmd:$M} already gone. This is true of every
Stata command. Write {cmd:\$M}, or put the value in
{cmd:_documentation/_project_meta.txt} by hand, where it is read back literally
and kept by every later {opt rebuild}. A project name, {opt path()}, or
{opt data()} that contains a dollar sign followed by a letter is rejected with
error 198.{p_end}

{phang}
Comment marks may appear in a description, URL, or note, as in
{cmd:description("all files in raw/*.csv")}. In the comment lines of the
do-files, {cmd:/*} is written as {cmd:/ *} and {cmd:///} as {cmd:// /}, so that
the lines after them still run.{p_end}

{phang}
A tilde is not changed, including in a URL such as
{cmd:url("https://example.edu/~Dave/data.csv")}.{p_end}


{marker tryit}{...}
{title:Try it now}

{pstd}
Click the lines below in order, because each step uses the one before it. The
demo is built in your temporary directory, so nothing is written to your own
folders, and your working directory is not changed. The steps are the same on
Windows, macOS, and Linux.{p_end}

{pstd}
If someone has already run this walkthrough on this machine, Step 1 stops with
error 602 because {cmd:projectbuilder} does not overwrite an existing project
(see Step 6). Add {opt rebuild} to Step 1 and read the rest as a refresh, or
delete the folder that Step 2 names and start over. On a shared server, give
{opt path()} a directory of your own instead of the temporary one.{p_end}

{pstd}{bf:Step 1.} Create a project with no data yet, in Stata's temporary
directory. Read the "Next steps" block it prints:{p_end}
{p 8 12 2}{stata `"projectbuilder pbdemo, path("`c(tmpdir)'") description("A walkthrough") topic(demo) publicfacing(no)"':. projectbuilder pbdemo, path("`c(tmpdir)'") description("A walkthrough") topic(demo) publicfacing(no)}{p_end}

{pstd}{bf:Step 2.} Store the path of the new project in a global. {cmd:r(path)}
is its absolute path:{p_end}
{p 8 12 2}{stata `"global pbdemo "`r(path)'""':. global pbdemo "`r(path)'"}{p_end}
{p 8 12 2}{stata `"display "$pbdemo""':. display "$pbdemo"}{p_end}

{pstd}{bf:Step 3.} Look at two of the files. Every path in the project is
derived from the {cmd:$root} in the control file:{p_end}
{p 8 12 2}{stata `"type "$pbdemo/_code/000_control.do""':. type "$pbdemo/_code/000_control.do"}{p_end}
{p 8 12 2}{stata `"type "$pbdemo/_documentation/Readme.md""':. type "$pbdemo/_documentation/Readme.md"}{p_end}

{pstd}{bf:Step 4.} Put some data in {cmd:01_raw/}:{p_end}
{p 8 12 2}{stata "sysuse auto, clear":. sysuse auto, clear}{p_end}
{p 8 12 2}{stata `"export delimited using "$pbdemo/01_raw/auto.csv", replace"':. export delimited using "$pbdemo/01_raw/auto.csv", replace}{p_end}

{pstd}{bf:Step 5.} Refresh the project. This is the command to rerun on every
data update:{p_end}
{p 8 12 2}{stata `"projectbuilder pbdemo, path("`c(tmpdir)'") rebuild"':. projectbuilder pbdemo, path("`c(tmpdir)'") rebuild}{p_end}
{p 8 12 2}{stata "describe":. describe}{p_end}

{pstd}
{cmd:describe} still shows the auto data, because the refresh did not change
it. If {cmd:convertanything} and {cmd:combineall} are installed, the run also
built {cmd:02_cleaned/pbdemo_analytic.dta}. If not, it printed the install
command for whichever one was missing and built everything else.{p_end}

{pstd}{bf:Step 6.} Confirm that the guards work. Both of these commands are
supposed to fail. The first stops with error 602 because a call without
{opt rebuild} never overwrites an existing project. The second stops with error
198, before any folder is created, because {opt publicfacing()} takes only yes,
no, or unsure:{p_end}
{p 8 12 2}{stata `"projectbuilder pbdemo, path("`c(tmpdir)'")"':. projectbuilder pbdemo, path("`c(tmpdir)'")}{p_end}
{p 8 12 2}{stata `"projectbuilder pbdemo2, path("`c(tmpdir)'") publicfacing(maybe)"':. projectbuilder pbdemo2, path("`c(tmpdir)'") publicfacing(maybe)}{p_end}

{pstd}{bf:Step 7.} Change one recorded value. The topic changes, but the
description, timeline, and creation date do not:{p_end}
{p 8 12 2}{stata `"projectbuilder pbdemo, path("`c(tmpdir)'") rebuild topic("procurement")"':. projectbuilder pbdemo, path("`c(tmpdir)'") rebuild topic("procurement")}{p_end}
{p 8 12 2}{stata `"type "$pbdemo/_documentation/_project_meta.txt""':. type "$pbdemo/_documentation/_project_meta.txt"}{p_end}

{pstd}{bf:Step 8.} Run the control file. It sets the path globals that every
other do-file in the project uses, and it is the only file you edit if the
project moves:{p_end}
{p 8 12 2}{stata `"do "$pbdemo/_code/000_control.do""':. do "$pbdemo/_code/000_control.do"}{p_end}
{p 8 12 2}{stata "macro list root raw cleaned":. macro list root raw cleaned}{p_end}

{pstd}
Run this step last, because the control file begins with {cmd:clear all}, which
drops the auto data that the steps above use. {cmd:clear all} clears data and
programs but not globals, so {cmd:$pbdemo} is still defined.{p_end}

{pstd}
You do not need to clean up. The demo is in your temporary directory, which the
operating system clears on its own schedule. {cmd:projectbuilder} never deletes
anything, so to remove a project you delete its folder yourself.{p_end}


{marker examples}{...}
{title:Examples}

{pstd}
The examples below run as written, from top to bottom, in one directory. The
project names are all distinct, so no example stops with error 602, and the
{opt rebuild} examples refresh a project that an earlier line created. Paths
use forward slashes, which Stata accepts on Windows as well as macOS and
Linux.{p_end}

{pstd}Create an empty project in the current directory, then look at the
documentation it wrote:{p_end}
{cmd}{...}
        . projectbuilder Ex01Feed, description("Monthly vendor extract")
        . type "Ex01Feed/_documentation/Readme.md"
{txt}{...}

{pstd}Create a project under a named base directory. The base is created if its
parent already exists:{p_end}
{cmd}{...}
        . projectbuilder Ex02Feed, path("projects")
{txt}{...}

{pstd}Create a subsource under a source. The project label joins them with an
underscore, so the analytic file is {cmd:Agency_Extract_analytic.dta}:{p_end}
{cmd}{...}
        . projectbuilder Agency/Extract, description("One agency extract")
{txt}{...}

{pstd}Quote a name that contains a space. An unquoted second word is an
error:{p_end}
{cmd}{...}
        . projectbuilder "Vendor Feed 2027", description("Quoted name")
{txt}{...}

{pstd}Refresh a project after new files arrive in {cmd:01_raw/}. The recorded
metadata is kept, and edited do-files in {cmd:_code/} are not changed:{p_end}
{cmd}{...}
        . projectbuilder Ex01Feed, rebuild
{txt}{...}

{pstd}Change one recorded value on a refresh. The other values stay as they
were:{p_end}
{cmd}{...}
        . projectbuilder Ex01Feed, rebuild topic("procurement")
{txt}{...}

{pstd}Refresh and reset the numbered do-files to the original templates,
discarding your edits to them:{p_end}
{cmd}{...}
        . projectbuilder Ex01Feed, rebuild replace
{txt}{...}

{pstd}Give the profiler the variables you expect to study. They are recorded,
not validated, so you can name variables that the analytic file does not have
yet:{p_end}
{cmd}{...}
        . projectbuilder Ex03Rates,                       ///
              outcomes(enroll_rate cost_pp) over(year region)
{txt}{...}

{pstd}Use the stored results in the next step of a script:{p_end}
{cmd}{...}
        . mkdir "drop"
        . sysuse auto, clear
        . export delimited using "drop/auto.csv", replace
        . quietly projectbuilder Ex04Auto, data("drop")
        . display "built " r(project) " with " r(nraw) " raw file(s)"
        . display "it lives at " r(path)
{txt}{...}

{pstd}Refresh a set of projects on a schedule. Each call keeps your edited
do-files and recorded values, so you can rerun it. Each call also adds a dated
copy of the analytic file to {cmd:02_cleaned/_archive/}:{p_end}
{cmd}{...}
        . foreach p in Ex01Feed Ex03Rates Ex04Auto {c -(}
          2.     capture noisily projectbuilder `p', rebuild
          3. {c )-}
{txt}{...}

{pstd}Create a project and copy in a folder of files, with the metadata and the
profiler variables in one call. This uses the {cmd:drop} folder made
two examples above:{p_end}
{cmd}{...}
        . projectbuilder Ex07Budgets,                                    ///
              data("drop")                                               ///
              description("County budget CSVs, one row per dept per FY") ///
              topic("local government, budgets") publicfacing(unsure)    ///
              timeline("annual") outcomes(total_budget) over(year dept)  ///
              descsave
{txt}{...}

{pstd}Record a source URL. It is fetched now if the address is reachable, and
the fetch is written into {cmd:100_data_download.do} either way. The address
below is a placeholder, so expect the fetch to fail and the project to be
created anyway, as it is when a real source is temporarily down:{p_end}
{cmd}{...}
        . projectbuilder Ex08Open, url("https://example.com/data.csv")
{txt}{...}

{pstd}Create a project without running the convert/combine pass, so
{cmd:01_raw/_converted/} and the analytic file are not built. Files named in
{opt data()} are still copied into {cmd:01_raw/}. This is also the fastest
option when a large dataset is loaded, because it skips the {helpb preserve}
that the pass would otherwise do:{p_end}
{cmd}{...}
        . projectbuilder Ex05Feed, noautoconvert
{txt}{...}

{pstd}Rebuild and render the documentation with {cmd:webdoc2} when it is
installed:{p_end}
{cmd}{...}
        . projectbuilder Ex01Feed, rebuild builddocs
{txt}{...}

{pstd}Write a literal dollar sign. Stata expands {cmd:$total} before
{cmd:projectbuilder} receives it, so escape it:{p_end}
{cmd}{...}
        . projectbuilder Ex06Cost, description("Reported in \$ millions")
{txt}{...}


{marker results}{...}
{title:Stored results}

{pstd}{cmd:projectbuilder} is {help return:rclass} and stores:{p_end}

{synoptset 16 tabbed}{...}
{p2col 5 16 20 2: Scalars}{p_end}
{synopt:{cmd:r(nraw)}}number of files in {cmd:01_raw/}{p_end}
{synopt:{cmd:r(nconverted)}}number of {cmd:.dta} files in {cmd:01_raw/_converted/}{p_end}
{synopt:{cmd:r(rebuilt)}}1 if this call refreshed an existing project, else 0{p_end}
{synopt:{cmd:r(nprojects)}}({cmd:sitebuild}) projects cataloged{p_end}
{synopt:{cmd:r(nmissing)}}({cmd:check}) companions not installed{p_end}
{p2col 5 16 20 2: Macros}{p_end}
{synopt:{cmd:r(project)}}project label (slashes become underscores){p_end}
{synopt:{cmd:r(path)}}absolute path of the project folder{p_end}
{synopt:{cmd:r(backup)}}path of the copy {opt rebuild} made of the previous analytic file{p_end}
{synopt:{cmd:r(catalog)}}({cmd:sitebuild}) path of the catalog page{p_end}
{synopt:{cmd:r(missing)}}({cmd:check}) names of the missing companions{p_end}
{p2colreset}{...}


{marker author}{...}
{title:Companion book}

{pstd}
{cmd:projectbuilder} is used in Chapters 2 and 6 of:{p_end}

{phang}
Booth, E. A., and E. Teas.  January 2027.
{it:Applied Program Evaluation Using Stata: A Practical Workflow from Data to}
{it:Deliverables}.  Austin, TX: Applied Evidence Press.
{browse "https://ericabooth.github.io/applied-evaluation-stata/"}{p_end}


{title:Authors}

{pstd}
Eric A. Booth, Sr Researcher, Texas 2036{break}
Support: {browse "mailto:eric.a.booth@gmail.com":eric.a.booth@gmail.com}{p_end}

{pstd}
Elizabeth Teas, Sr Research Scientist, Far Harbor, LLC{break}
{browse "mailto:easohns@gmail.com":easohns@gmail.com}{p_end}

{hline}
