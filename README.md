# projectbuilder

`projectbuilder` creates the folders and do-files for a data-analysis project in
Stata: folders for raw data, analytic data, output, and documentation, and a set
of numbered do-files. If the data already exists, `projectbuilder` also copies it
in, converts it, appends it into one analytic file, and writes a documentation
page. If the data comes later, create the project now and run the command again
with `rebuild` when files arrive or change.

Companion package to *Applied Program Evaluation Using Stata* (Booth & Teas).
It uses no template folders and no shell commands, and it is written for macOS,
Windows, and Linux.

## Install

From SSC:

```stata
ssc install projectbuilder
```

From GitHub (version 2.1.7, the latest):

```stata
net install projectbuilder, from("https://raw.githubusercontent.com/ericabooth/projectbuilder-stata-public/main/") replace
help projectbuilder
```

The `check` and `sitebuild` subcommands need version 2.1.0 or newer. Type
`which projectbuilder` to see the version you have.

`net install` copies the command and its help file. The test file is ancillary,
so fetch it separately if you want to run it:

```stata
net get projectbuilder, from("https://raw.githubusercontent.com/ericabooth/projectbuilder-stata-public/main/") replace
```

Requires Stata 16.0 or newer. Other packages are optional and are listed under
Optional dependencies.


<img width="2400" height="1260" alt="projectbuilder and srctag" src="assets/projectbuilder_srctag_suite.png" />

## Quick start

### Workflow A: the data already exists

Give `data()` a folder of files, `url()` a source address, or both.
`projectbuilder` copies the files into
`01_raw/` and builds the documentation. The conversion into
`01_raw/_converted/` requires `convertanything`, and the append into
`02_cleaned/<project>_analytic.dta` requires `combineall`; neither is installed
by default, and the run prints the install command for whichever is missing.

```stata
cd "~/projects"
projectbuilder CountyBudgets,                                     ///
    data("~/Desktop/budget_drop")                                ///
    description("County budget CSVs, one row per dept per FY")   ///
    topic("local government, budgets") publicfacing(unsure)      ///
    timeline("annual") outcomes(total_budget) over(year dept) descsave
```

Check that `02_cleaned/CountyBudgets_analytic.dta` exists before running
`300_labels.do`, which opens it. If the optional companions were missing, the
file is not there yet and `300_labels.do` stops with `r(601)`.

### Workflow B: the data comes later

Create the project without `data()` or `url()`, put files in `01_raw/` when they
arrive, and run the command again with `rebuild`. Do the same for each later
refresh. A `rebuild` never overwrites a do-file you have edited unless you add
`replace`:

```stata
projectbuilder VendorFeed, description("Monthly vendor extract")
* ... later, after dropping files into VendorFeed/01_raw/ ...
projectbuilder VendorFeed, rebuild
```

A `rebuild` builds the analytic file again from `01_raw/`, so labels and other
changes saved in the previous file are not in the new one. It first copies the
previous file to `02_cleaned/_archive/`, with the date and time in the name. Run
`300_labels.do` and the later steps again after each `rebuild`.

When `data()` or `url()` brings in a file with the same name as a different file
in `01_raw/`, the earlier file is copied to `01_raw/_archive/` before it is
replaced. `rebuild` tries a recorded `url()` again; if the address cannot be
reached, the file fetched earlier stays as it is.

This creates the following folder:

```
VendorFeed/
├── 01_raw/                raw source files (write-once)
│   ├── _archive/
│   └── _converted/        one .dta per raw file (convertanything)
├── 02_cleaned/            <project>_analytic.dta is saved here
│   └── _archive/          earlier analytic files, copied by rebuild
├── 03_output/             logs, tables, exhibits
│   └── _archive/
├── _code/
│   ├── 000_control.do         every path in one place; run-all block
│   ├── 100_data_download.do
│   ├── 200_data_management.do convertanything -> combineall
│   ├── 300_labels.do
│   ├── 400_data_profiler.do
│   ├── 500_aggregation.do
│   ├── 600_analysis.do
│   └── _archive/
├── _documentation/
│   ├── index.do             webdoc2 source
│   ├── _runall.do           renders website/index.html
│   ├── _project_meta.txt    recorded metadata, read back on rebuild
│   ├── Readme.md
│   ├── header_fallback.html self-contained render header (derived)
│   ├── run_log.txt          per-stage runtimes (written by the run-all block)
│   ├── website/index.html
│   └── _archive/
└── _archive/
```

`000_control.do` sets the language version and sets `$root` to the absolute path
of the new folder (one loudly commented line, which you edit if the project
moves). It derives `$raw`, `$converted`, `$cleaned`, `$output`, `$code`, and
`$docs` from `$root`, and it ends with a run-all block for the numbered do-files.
The version line is `version 16.0`, the oldest release this package supports, even
when a newer Stata wrote the file, so the control file still runs for a teammate
on an older Stata. Raise it by hand if the project needs newer syntax.

Put every data file directly in `01_raw/`. Files in a subfolder are converted but are
not in the analytic file.

## Recorded metadata

`description()`, `url()`, `topic()`, `publicfacing()`, `timeline()`,
`othernotes()`, `outcomes()`, `over()`, `descsave`, and the creation date are written to
`_documentation/_project_meta.txt` as `key=value` lines and read back on every
later call. If you type only `rebuild`, the metadata you gave when you created the
project stays as it was. An option given on the current call replaces the recorded
value. The `Created` row is the date the project was first created, and a rebuild
does not change it. The build date and time appear in the footer of `index.html`
and `Readme.md`.

`_documentation/index.do` is guarded like the numbered do-files, so a `rebuild`
without `replace` leaves it as written. Because it and the regenerated
`index.html` both come from the same recorded metadata, they agree after a
rebuild unless you edit one of them by hand.

## Optional dependencies

None are required. `projectbuilder` looks for each one with `capture which`. If a
command is missing, the generated do-file still contains the call as a working
example, the automatic pass skips that step, and a one-line note names the missing
command.

| Package | What it adds | Install |
|---------|--------------|---------|
| `convertanything` | bulk-convert `01_raw/` to `.dta` in `01_raw/_converted/` | `ssc install convertanything` |
| `combineall` | append/merge the converted files into the analytic file | `ssc install combineall` |
| `descsave` | codebook (.dta plus .xlsx) from `300_labels.do` | `ssc install descsave` |
| `srctag` / `srcfind` | tag and search each variable's source lineage | `ssc install srctag` |
| `datadictionary` | codebook workbook, including srctag's tags | `ssc install datadictionary` |
| `webdoc2` | render a more detailed `index.html` | `ssc install webdoc`, then `net install webdoc2` (author's GitHub) |

You do not need to set up a header for `webdoc2`. On every run, projectbuilder
writes a self-contained `header_fallback.html` into the project's
`_documentation/`, and the page uses it when webdoc2's own themed `header.html` is
not installed. The fallback header and the `sitebuild` catalog page use fixed
heading colors (navy `#1b2d55`, with an orange `#d44500` rule in the fallback
header), which affect only the look of the page. For your own colors, put your own
`header.html` in `_documentation/`.

Run `projectbuilder check` (version 2.1.0 or newer) to see every companion's
status in one table, with clickable install commands.

`combineall`, `srctag`, and `datadictionary` together record where each variable
came from. `combineall` writes `char[source]` on each variable it renames through a
rename map (`map()`). The generated `300_labels.do` has a commented `srctag` call
where you add what `combineall` leaves out (agency, vintage, URL).
`datadictionary` then puts these tags in a codebook workbook that a client can
read without Stata. The `combineall` call that projectbuilder writes has no
`map()`. If column names change between files, add one in
`200_data_management.do`, and run that file again after a `rebuild`, which
repeats the plain append. The srctag package's help files document the full
chain (`help srctag`, section "Related packages").

When `webdoc2` is not installed, `projectbuilder` writes a plain but complete
`index.html` and `Readme.md` directly, so the project always has documentation.

## Stored results

`projectbuilder` is `rclass` and stores:

- `r(project)`: project label (slashes become underscores)
- `r(path)`: absolute path of the project folder
- `r(nraw)`: number of files in `01_raw/`
- `r(nconverted)`: number of `.dta` files in `01_raw/_converted/`
- `r(rebuilt)`: `1` if this call refreshed an existing project, else `0`
- `r(backup)`: path of the copy that `rebuild` made of the previous analytic file

`projectbuilder sitebuild` stores `r(nprojects)` (projects cataloged) and
`r(catalog)` (path of the catalog page). `projectbuilder check` stores
`r(nmissing)` (companions not installed) and `r(missing)` (their names).

## Subcommands

```stata
projectbuilder sitebuild [, path(folder) title(text)]
projectbuilder check
```

Both need version 2.1.0 or newer (see Install).

`sitebuild` scans a base folder (default the current one) for projects, meaning
folders that contain `_documentation/_project_meta.txt`, and writes
`projects_index.html` and `projects_index.md` there. A first-level folder with
no metadata file is searched one level down, so a `Source/Subsource` project
such as `projectbuilder Agency/Extract` is cataloged as `Agency/Extract`.
`check` prints one table of the optional companions with clickable install
commands.

## Your data in memory

`projectbuilder` does not change the dataset in memory, so you can create or
refresh a project in the middle of an analysis session. The automatic pass does
load data (`convertanything` runs with `clear`, and `combineall` does its own `use`
and `save`), so the command runs that pass, and the `builddocs` render, under
`preserve`. `noautoconvert` skips the pass and its `preserve`.

## Testing

`test_projectbuilder.do` creates projects in a temporary directory and checks both
workflows. It checks that repeated rebuilds give the same project and keep edited
do-files and metadata, that files you put in `_converted/` yourself are combined,
and that a second call without `rebuild` is refused (602). It also covers name and
option validation (198), nesting, HTML escaping, and the generated control file. It
runs every example printed in the help file, the clickable *Try it now*
walkthrough, and the generated do-files from start to finish. It uses synthetic
data only.

If you installed rather than cloned, get the file first with `net get
projectbuilder` (see [Install](#install)); it is saved in the current directory.

The test looks for the package in the folder you give as an argument, then in an
existing `$pkgroot`, then in the current directory, and last with
`findfile projectbuilder.ado`. It uses the first one it finds. Run it from the package folder with no arguments, or from any scratch directory
by naming the package folder:

```
stata-mp -b do test_projectbuilder.do
stata-mp -b do test_projectbuilder.do "/path/to/projectbuilder-stata-public"
```

## Changelog

- **2.1.7** (2026-12-27): `description()`, `url()`, and `othernotes()` may
  contain comment marks, as in `raw/*.csv`, and `\$name`, as in
  `?\$limit=50`. `sitebuild` replaces only a catalog
  that projectbuilder wrote.
- **2.1.6** (2026-12-27): a `rebuild` names the files in `01_raw/_converted/`
  that it did not write. The run says when converted files are in subfolders, which
  are not in the analytic file.
- **2.1.5** (2026-12-27): when `data()` or `url()` replaces a file in `01_raw/`
  with a different one, the earlier file is copied to `01_raw/_archive/`. The run
  names each variable that is text in some converted files and numeric in
  others.
- **2.1.4** (2026-12-26): `rebuild` copies the analytic file to
  `02_cleaned/_archive/`, with the date and time in the name, before it writes
  a new one. `r(backup)` has the path of the copy.
- **2.1.3** (2026-12-25): the links in the `projectbuilder sitebuild` catalog
  pages work for project names with spaces, parentheses, and other special
  characters (`Vendor Feed 2027`).
- **2.1.2** (2026-11-09): `projectbuilder sitebuild` also catalogs projects made
  with the `Source/Subsource` form, which are one level down
  (`Agency/Extract`).
- **2.1.1** (2026-11-09): a leading `~` in `path()`,
  `projectbuilder sitebuild, path()`, and `data()` means the home folder.
- **2.1.0** (2026-08-08):
  - The documentation page needs only `webdoc` and `webdoc2` to render, and it
    displays offline.
  - `projectbuilder sitebuild` writes one catalog page that links every
    project's documentation in a base folder.
  - `projectbuilder check` lists every optional companion, whether it is
    installed, what it adds, and how to install it, with `r(missing)` and
    `r(nmissing)` for scripts.
  - The control file times each stage and writes `_documentation/run_log.txt`.
  - A rebuild reports how many raw files are new, changed, and unchanged, and
    names the changed ones.
- **2.0.1** (2026-07-31):
  - The dataset in memory is preserved while the raw files are converted and
    combined.
  - `builddocs` copies the rendered page to
    `_documentation/website/index.html` and reports the result in one line.
  - `300_labels.do` saves the `descsave` codebook as `.dta` and `.xlsx`.
  - Option values may contain `~` and `$`, `path()` may be relative, and
    `path()` and `data()` are checked before anything is written.
  - The `Rerun:` hint always includes `path()`, `descsave` is recorded in
    `_project_meta.txt`, and `r(rebuilt)` is 1 only when an existing project
    was refreshed.
  - The help file has a Quick start.
- **2.0.0** (2026-07-07): first public version of the rewrite for Stata 16.

## Companion book

`projectbuilder` is used in Chapters 2 and 6 of:

Booth, E. A., and E. Teas. January 2027. *Applied Program Evaluation Using Stata:
A Practical Workflow from Data to Deliverables*. Austin, TX: Applied Evidence Press.
<https://ericabooth.github.io/applied-evaluation-stata/>

## Authors

Eric A. Booth, Sr Researcher, Texas 2036 (eric.a.booth@gmail.com)

Elizabeth Teas, Sr Research Scientist, Far Harbor, LLC (easohns@gmail.com)

Support: eric.a.booth@gmail.com

## License

MIT. See [LICENSE](LICENSE).
