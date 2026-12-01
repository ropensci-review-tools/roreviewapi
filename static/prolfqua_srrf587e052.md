# srr report for [prolfqua](https://github.com/fgcz/prolfqua)



[Click here for full text of all standards](https://stats-devguide.ropensci.org/standards.html)







## Standards with `srrstats` tag



**Numbers of standards:**

-  EA :  32  /  34

-  G :  64  /  68

-  RE :  44  /  48

- Total : 140 / 150





### R directory



Standards on line#70 of file [R/BinomialNested.R](https://github.com/fgcz/prolfqua/blob/main/R/BinomialNested.R#L70):

- G5.8d Data outside the scope of the algorithm (for example, data with more fields (columns) than observations (rows) for some regression algorithms)

Standards on line#49 of file [R/ContrastsFacadeBase.R](https://github.com/fgcz/prolfqua/blob/main/R/ContrastsFacadeBase.R#L49):

- RE1.3 Regression Software which passes or otherwise transforms aspects of input data onto output structures should ensure that those output structures retain all relevant aspects of input data, notably including row and column names, and potentially information from other `attributes()`.

- RE4.8 Response variables, and associated "metadata" where applicable.

Standards on line#116 of file [R/ContrastsFacadeMethods.R](https://github.com/fgcz/prolfqua/blob/main/R/ContrastsFacadeMethods.R#L116):

- EA4.1 EDA Software should implement parameters to enable explicit control of numeric precision

- EA5.2 Screen-based output should never rely on default print formatting of `numeric` types, rather should also use some version of `round(., digits)`, `formatC`, `sprintf`, or similar functions for numeric formatting according the parameter described in* **EA4.1**.

- RE4.17 Model objects returned by Regression Software should implement or appropriately extend a default `print` method which provides an on-screen summary of model (input) parameters and (output) coefficients.

Standards on line#160 of file [R/ContrastsFacadeMethods.R](https://github.com/fgcz/prolfqua/blob/main/R/ContrastsFacadeMethods.R#L160):

- RE4.18 Regression Software may also implement `summary` methods for model objects, and in particular should implement distinct `summary` methods for any cases in which calculation of summary statistics is computationally non-trivial (for example, for bootstrapped estimates of confidence intervals).* 

Standards on line#209 of file [R/ContrastsFacadeMethods.R](https://github.com/fgcz/prolfqua/blob/main/R/ContrastsFacadeMethods.R#L209):

- RE4.6 The variance-covariance matrix of the model parameters (via `vcov()`)

Standards on line#234 of file [R/ContrastsFacadeMethods.R](https://github.com/fgcz/prolfqua/blob/main/R/ContrastsFacadeMethods.R#L234):

- RE4.3 Confidence intervals on those coefficients (via `confint()`)

Standards on line#253 of file [R/ContrastsFacadeMethods.R](https://github.com/fgcz/prolfqua/blob/main/R/ContrastsFacadeMethods.R#L253):

- RE4.4 The specification of the model, generally as a formula (via `formula()`)

Standards on line#258 of file [R/ContrastsFacadeMethods.R](https://github.com/fgcz/prolfqua/blob/main/R/ContrastsFacadeMethods.R#L258):

- RE4.5 Numbers of observations submitted to model (via `nobs()`)

Standards on line#264 of file [R/ContrastsFacadeMethods.R](https://github.com/fgcz/prolfqua/blob/main/R/ContrastsFacadeMethods.R#L264):

- RE4.9 Modelled values of response variables.

Standards on line#276 of file [R/ContrastsFacadeMethods.R](https://github.com/fgcz/prolfqua/blob/main/R/ContrastsFacadeMethods.R#L276):

- RE4.16 Regression Software which models distinct responses for different categorical groups should include the ability to submit new groups to `predict()` methods.* 

Standards on line#299 of file [R/ContrastsFacadeMethods.R](https://github.com/fgcz/prolfqua/blob/main/R/ContrastsFacadeMethods.R#L299):

- RE4.10 Model Residuals, including sufficient documentation to enable interpretation of residuals, and to enable users to submit residuals to their own tests.

Standards on line#313 of file [R/ContrastsFacadeMethods.R](https://github.com/fgcz/prolfqua/blob/main/R/ContrastsFacadeMethods.R#L313):

- RE6.0 Model objects returned by Regression Software (see* **RE4***) should have default `plot` methods, either through explicit implementation, extension of methods for existing model objects, or through ensuring default methods work appropriately.

- RE6.1 Where the default `plot` method is **NOT** a generic `plot` method dispatched on the class of return objects (that is, through an S3-type `plot.<myclass>` function or equivalent), that method dispatch (or equivalent) should nevertheless exist in order to explicitly direct users to the appropriate function.

- RE6.2 The default `plot` method should produce a plot of the `fitted` values of the model, with optional visualisation of confidence intervals or equivalent.* 

Standards on line#47 of file [R/ContrastsFacades.R](https://github.com/fgcz/prolfqua/blob/main/R/ContrastsFacades.R#L47):

- G2.13 Statistical Software should implement appropriate checks for missing data as part of initial pre-processing prior to passing data to analytic algorithms.

Standards on line#292 of file [R/ContrastsROPECA.R](https://github.com/fgcz/prolfqua/blob/main/R/ContrastsROPECA.R#L292):

- G5.4a For new methods, it can be difficult to separate out correctness of the method from the correctness of the implementation, as there may not be reference for comparison. In this case, testing may be implemented against simple, trivial cases or against multiple implementations such as an initial R implementation compared with results from a C/C++ implementation.

- G5.6a Parameter recovery tests should generally be expected to succeed within a defined tolerance rather than recovering exact values.

Standards on line#55 of file [R/LFQData.R](https://github.com/fgcz/prolfqua/blob/main/R/LFQData.R#L55):

- G2.8 Software should provide appropriate conversion or dispatch routines as part of initial pre-processing to ensure that all other sub-functions of a package receive inputs of a single defined class or type.

- RE4.13 Predictor variables, and associated "metadata" where applicable.* 

- RE7.2 Demonstrate that output objects retain aspects of input data such as row or case names (see **RE1.3**).

Standards on line#534 of file [R/LFQData.R](https://github.com/fgcz/prolfqua/blob/main/R/LFQData.R#L534):

- G2.4b explicit conversion to continuous via `as.numeric()`

- EA2.6 Routines should appropriately process vector data regardless of additional attributes* 

Standards on line#570 of file [R/LFQData.R](https://github.com/fgcz/prolfqua/blob/main/R/LFQData.R#L570):

- EA4.2 The primary routines of EDA Software should return objects for which default `print` and `plot` methods give sensible results. Default `summary` methods may also be implemented.* 

Standards on line#421 of file [R/LFQDataPlotter.R](https://github.com/fgcz/prolfqua/blob/main/R/LFQDataPlotter.R#L421):

- G4.0 Statistical Software which enables outputs to be written to local files should parse parameters specifying file names to ensure appropriate file suffixes are automatically generated where not provided.* 

Standards on line#110 of file [R/LFQDataTransformer.R](https://github.com/fgcz/prolfqua/blob/main/R/LFQDataTransformer.R#L110):

- G2.16 All functions should also provide options to handle undefined values (e.g., `NaN`, `Inf` and `-Inf`), including potentially ignoring or removing such values.* 

- RE2.3 Where applicable, Regression Software should enable data to be centred (for example, through converting to zero-mean equivalent values; or to z-scores) or offset (for example, to zero-intercept equivalent values) via additional parameters, with the effects of any such parameters clearly documented and tested.

Standards on line#431 of file [R/LFQDataTransformer.R](https://github.com/fgcz/prolfqua/blob/main/R/LFQDataTransformer.R#L431):

- G5.8c Data with all-`NA` fields or columns or all identical fields or columns

Standards on line#38 of file [R/Model.R](https://github.com/fgcz/prolfqua/blob/main/R/Model.R#L38):

- RE4.0 Regression Software should return some form of "model" object, generally through using or modifying existing class structures for model objects (such as `lm`, `glm`, or model objects from other packages), or creating a new class of model objects.

- RE4.11 Goodness-of-fit and other statistics associated such as effect sizes with model coefficients.

- RE4.2 Model coefficients (via `coef()` / `coefficients()`)

Standards on line#157 of file [R/build_contrast_analysis.R](https://github.com/fgcz/prolfqua/blob/main/R/build_contrast_analysis.R#L157):

- G1.1 Statistical Software should document whether the algorithm(s) it implements are:* - *The first implementation of a novel algorithm*; or - *The first implementation within **R** of an algorithm which has previously been implemented in other languages or contexts*; or - *An improvement on other implementations of similar algorithms in **R***. 

- G1.6 Software should include code necessary to compare performance claims with alternative implementations in other R packages.* 

- G2.1a Provide explicit secondary documentation of expectations on data types of all vector inputs.

- G2.3b Either: use `tolower()` or equivalent to ensure input of character parameters is not case dependent; or explicitly document that parameters are strictly case-sensitive.

- RE1.0 Regression Software should enable models to be specified via a formula interface, unless reasons for not doing so are explicitly documented.

- RE2.1 Regression Software should implement explicit parameters controlling the processing of missing values, ideally distinguishing `NA` or `NaN` values from `Inf` values (for example, through use of `na.omit()` and related functions from the `stats` package).* 

- RE4.12 Where appropriate, functions used to transform input data, and associated inverse transform functions.* 

- RE5.0 Scaling relationships between sizes of input data (numbers of observations, with potential extension to numbers of variables/columns) and speed of algorithm.* 

Standards on line#94 of file [R/conditions.R](https://github.com/fgcz/prolfqua/blob/main/R/conditions.R#L94):

- G1.4a All internal (non-exported) functions should also be documented in standard [`roxygen2`](https://roxygen2.r-lib.org/) format, along with a final `@noRd` tag to suppress automatic generation of `.Rd` files or [`@keywords internal`](https://roxygen2.r-lib.org/reference/tags-index-crossref.html?q=keywords%20internal#null) if documentation is still desired.* 

- G2.3 For univariate character input:

- G2.3a Use `match.arg()` or equivalent where applicable to only permit expected values.

Standards on line#122 of file [R/conditions.R](https://github.com/fgcz/prolfqua/blob/main/R/conditions.R#L122):

- G2.0 Implement assertions on lengths of inputs, particularly through asserting that inputs expected to be single- or multi-valued are indeed so.

- G2.6 Software which accepts one-dimensional input should ensure values are appropriately pre-processed regardless of class structures.* 

Standards on line#165 of file [R/conditions.R](https://github.com/fgcz/prolfqua/blob/main/R/conditions.R#L165):

- G2.1 Implement assertions on types of inputs (see the initial point on nomenclature above).

- G2.12 Software should ensure that `data.frame`-like tabular objects which have list columns should ensure that those columns are appropriately pre-processed either through being removed, converted to equivalent vector columns where appropriate, or some other appropriate treatment such as an informative error. This behaviour should be tested.* 

- G5.8 *Edge condition tests** *to test that these conditions produce expected behaviour such as clear warnings or errors when confronted with data with extreme properties including but not limited to:

Standards on line#203 of file [R/conditions.R](https://github.com/fgcz/prolfqua/blob/main/R/conditions.R#L203):

- EA2.1 All values in an index column must be unique, and this uniqueness should be affirmed as a pre-processing step for all input data.

Standards on line#254 of file [R/conditions.R](https://github.com/fgcz/prolfqua/blob/main/R/conditions.R#L254):

- RE2.4 Regression Software should implement pre-processing routines to identify whether aspects of input data are perfectly collinear, notably including:

- RE2.4a Perfect collinearity among predictor variables

Standards on line#316 of file [R/conditions.R](https://github.com/fgcz/prolfqua/blob/main/R/conditions.R#L316):

- G2.2 Appropriately prohibit or restrict submission of multivariate input to parameters expected to be univariate.

Standards on line#175 of file [R/prolfqua-package.R](https://github.com/fgcz/prolfqua/blob/main/R/prolfqua-package.R#L175):

- G1.0 Statistical Software should list at least one primary reference from published academic literature.* 

- G1.2 Statistical Software should include a* Life Cycle Statement *describing current and anticipated future states of development.* 

- G1.3 All statistical terminology should be clarified and unambiguously defined.* 

- G1.4 Software should use [`roxygen2`](https://roxygen2.r-lib.org/) to document all functions.

- G1.5 Software should include all code necessary to reproduce results which form the basis of performance claims made in associated publications.* 

- G2.4 Provide appropriate mechanisms to convert between different data types, potentially including:

- EA1.0 Identify one or more target audiences for whom the software is intended

Standards on line#282 of file [R/simulate_LFQ_data.R](https://github.com/fgcz/prolfqua/blob/main/R/simulate_LFQ_data.R#L282):

- G2.0a Provide explicit secondary documentation of any expectations on lengths of inputs

- G2.4a explicit conversion to `integer` via `as.integer()`

- G5.1 Data sets created within, and used to test, a package should be exported (or otherwise made generally available) so that users can confirm tests and run examples.* 

- G5.5 Correctness tests should be run with a fixed random seed

Standards on line#31 of file [R/srr-stats-eda.R](https://github.com/fgcz/prolfqua/blob/main/R/srr-stats-eda.R#L31):

- EA1.1 Identify the kinds of data the software is capable of analysing (see *Kinds of Data* below).

- EA1.2 Identify the kinds of questions the software is intended to help explore.* 

- EA1.3 Identify the kinds of data each function is intended to accept as input* 

- EA2.0 EDA Software which accepts standard tabular data and implements or relies upon extensive table filter and join operations should utilise an **index column** system

- EA2.2 Index columns should be explicitly identified, either:

- EA2.2a by using an appropriate class system, or

- EA2.3 Table join operations should not be based on any assumed variable or column names* 

- EA3.0 The algorithmic components of EDA Software should enable automated extraction and/or reporting of statistics as some sufficiently "meta" level (such as variable or model selection), for which previous or reference implementations require manual intervention.

- EA3.1 EDA software should enable standardised comparison of inputs, processes, models, or outputs which previous or reference implementations otherwise only enable in some comparably unstandardised form.* 

- EA5.4 All visualisations should ensure values are rounded sensibly (for example, via `pretty()` function).

- EA5.5 All visualisations should include units on all axes where such are specified or otherwise obtainable from input data or other routines.* 

- EA6.0a Classes and types of objects

- EA6.0c Column names (or equivalent) of tabular objects

- EA6.0e Values of single-valued objects; for `numeric` values either using `testthat::expect_equal()` or equivalent with a defined value for the `tolerance` parameter, or using `round(..., digits = x)` with some defined value of `x` prior to testing equality.* 

Standards on line#22 of file [R/srr-stats-standards.R](https://github.com/fgcz/prolfqua/blob/main/R/srr-stats-standards.R#L22):

- G2.11 Software should ensure that `data.frame`-like tabular objects which have columns which do not themselves have standard class attributes (typically, `vector`) are appropriately processed, and do not error without reason. This behaviour should be tested. Again, columns created by the [`units` package](https://github.com/r-quantities/units/) provide a good test case.

- RE2.2 Regression Software should provide different options for processing missing values in predictor and response data. For example, it should be possible to fit a model with no missing predictor data in order to generate values for all associated response points, even where submitted response values may be missing.

- RE3.2 Ensure that convergence thresholds have sensible default values, demonstrated through explicit documentation.

Standards on line#43 of file [R/tidyMS_R6_Modelling.R](https://github.com/fgcz/prolfqua/blob/main/R/tidyMS_R6_Modelling.R#L43):

- RE3.0 Issue appropriate warnings or other diagnostic messages for models which fail to converge.

- RE4.1 Regression Software may enable an ability to generate a model object without actually fitting values. This may be useful for controlling batch processing of computationally intensive fitting algorithms.* 

Standards on line#145 of file [R/tidyMS_build_model.R](https://github.com/fgcz/prolfqua/blob/main/R/tidyMS_build_model.R#L145):

- G2.14b ignore missing data with default warnings or messages issued

Standards on line#219 of file [R/tidyMS_build_model.R](https://github.com/fgcz/prolfqua/blob/main/R/tidyMS_build_model.R#L219):

- G2.14 Where possible, all functions should provide options for users to specify how to handle missing (`NA`) data, with options minimally including:

- G2.14c replace missing data with appropriately imputed values

Standards on line#277 of file [R/tidyMS_build_model.R](https://github.com/fgcz/prolfqua/blob/main/R/tidyMS_build_model.R#L277):

- G5.8a Zero-length data

Standards on line#891 of file [R/tidyMS_build_model.R](https://github.com/fgcz/prolfqua/blob/main/R/tidyMS_build_model.R#L891):

- RE3.1 Enable such messages to be optionally suppressed, yet should ensure that the resultant model object nevertheless includes sufficient data to identify lack of convergence.

- RE4.7 Where appropriate, convergence statistics* 

Standards on line#97 of file [R/tidyMS_contrasts.R](https://github.com/fgcz/prolfqua/blob/main/R/tidyMS_contrasts.R#L97):

- RE1.1 Regression Software should document how formula interfaces are converted to matrix representations of input data.* 

Standards on line#338 of file [R/tidyMS_contrasts.R](https://github.com/fgcz/prolfqua/blob/main/R/tidyMS_contrasts.R#L338):

- RE7.1 Tests with noiseless, exact relationships between predictor (independent) and response (dependent) data.

Standards on line#50 of file [R/tidyMS_data_setup.R](https://github.com/fgcz/prolfqua/blob/main/R/tidyMS_data_setup.R#L50):

- G2.4c explicit conversion to character via `as.character()` (and not `paste` or `paste0`)

- G2.4d explicit conversion to factor via `as.factor()`

- G2.4e explicit conversion from factor via `as...()` functions

- G2.5 Where inputs are expected to be of `factor` type, secondary documentation should explicitly state whether these should be `ordered` or not, and those inputs should provide appropriate error or other routines to ensure inputs follow these expectations.* 

Standards on line#307 of file [R/tidyMS_data_setup.R](https://github.com/fgcz/prolfqua/blob/main/R/tidyMS_data_setup.R#L307):

- G2.9 Software should issue diagnostic messages for type conversion in which information is lost (such as conversion of variables from factor to character; standardisation of variable names; or removal of meta-data such as those associated with [`sf`-format](https://r-spatial.github.io/sf/) data) or added (such as insertion of variable or column names where none were provided).* 

- RE1.2 Regression Software should document expected format (types or classes) for inputting predictor variables, including descriptions of types or classes which are not accepted.* 

- RE1.3a Where otherwise relevant information is not transferred, this should be explicitly documented.* 

- RE2.0 Regression Software should document any transformations applied to input data, for example conversion of label-values to `factor`, and should provide ways to explicitly avoid any default transformations (with error or warning conditions where appropriate).

Standards on line#83 of file [R/tidyMS_missingness_imputation.R](https://github.com/fgcz/prolfqua/blob/main/R/tidyMS_missingness_imputation.R#L83):

- G2.15 Functions should never assume non-missingness, and should never pass data with potential missing values to any base routines with default `na.rm = FALSE`-type parameters (such as [`mean()`](https://stat.ethz.ch/R-manual/R-devel/library/base/html/mean.html), [`sd()`](https://stat.ethz.ch/R-manual/R-devel/library/stats/html/sd.html) or [`cor()`](https://stat.ethz.ch/R-manual/R-devel/library/stats/html/cor.html)).

Standards on line#19 of file [R/tidyMS_moderation.R](https://github.com/fgcz/prolfqua/blob/main/R/tidyMS_moderation.R#L19):

- G5.4 *Correctness tests** *to test that statistical algorithms produce expected results to some fixed test data sets (potentially through comparisons using binding frameworks such as [RStata](https://github.com/lbraglia/RStata)).

- G5.4b For new implementations of existing methods, correctness tests should include tests against previous implementations. Such testing may explicitly call those implementations in testing, preferably from fixed-versions of other software, or use stored outputs from those where that is not possible.

Standards on line#243 of file [R/tidyMS_moderation.R](https://github.com/fgcz/prolfqua/blob/main/R/tidyMS_moderation.R#L243):

- G5.4a For new methods, it can be difficult to separate out correctness of the method from the correctness of the implementation, as there may not be reference for comparison. In this case, testing may be implemented against simple, trivial cases or against multiple implementations such as an initial R implementation compared with results from a C/C++ implementation.

Standards on line#540 of file [R/tidyMS_plotting.R](https://github.com/fgcz/prolfqua/blob/main/R/tidyMS_plotting.R#L540):

- G3.1 Statistical software which relies on covariance calculations should enable users to choose between different algorithms for calculating covariances, and should not rely solely on covariances from the `stats::cov` function.

- G3.1a The ability to use arbitrarily specified covariance methods should be documented (typically in examples or vignettes).* 

Standards on line#170 of file [R/tidyMS_reshaping.R](https://github.com/fgcz/prolfqua/blob/main/R/tidyMS_reshaping.R#L170):

- G2.10 Software should ensure that extraction or filtering of single columns from tabular inputs should not presume any particular default behaviour, and should ensure all column-extraction operations behave consistently regardless of the class of tabular data used as input.* 

- G2.7 Software should accept as input as many of the above standard tabular forms as possible, including extension to domain-specific forms.* 

- EA2.4 Use and demand an explicit class system for such input (for example, via the [`DM` package](https://github.com/krlmlr/dm)).

- EA2.5 Ensure all individual tables follow the above standards for Index Columns* 

Standards on line#50 of file [R/tidyMS_variance_explained.R](https://github.com/fgcz/prolfqua/blob/main/R/tidyMS_variance_explained.R#L50):

- RE4.11 Goodness-of-fit and other statistics associated such as effect sizes with model coefficients.

Standards on line#632 of file [R/utilities.R](https://github.com/fgcz/prolfqua/blob/main/R/utilities.R#L632):

- RE2.4b Perfect collinearity between independent and dependent variables* 

Standards on line#662 of file [R/utilities.R](https://github.com/fgcz/prolfqua/blob/main/R/utilities.R#L662):

- G3.0 Statistical software should never compare floating point numbers for equality. All numeric equality comparisons should either ensure that they are made between integers, or use appropriate tolerances for approximate equality.* 



### tests directory



Standards on line#10 of file [tests/testthat/helper-extended.R](https://github.com/fgcz/prolfqua/blob/main/tests/testthat/helper-extended.R#L10):

- G5.10 Extended tests should included and run under a common framework with other tests but be switched on by flags such as as a `<MYPKG>_EXTENDED_TESTS="true"` environment variable.* - The extended tests can be then run automatically by GitHub Actions for example by adding the following to the `env` section of the workflow: 

- G5.12 Any conditions necessary to run extended tests such as platform requirements, memory, expected runtime, and artefacts produced that may need manual inspection, should be described in developer documentation such as a `CONTRIBUTING.md` or `tests/README.md` file.

Standards on line#9 of file [tests/testthat/test-assumptions.R](https://github.com/fgcz/prolfqua/blob/main/tests/testthat/test-assumptions.R#L9):

- RE1.4 Regression Software should document any assumptions made with regard to input data; for example distributional assumptions, or assumptions that predictor data have mean values of zero. Implications of violations of these assumptions should be both documented and tested.* 

Standards on line#12 of file [tests/testthat/test-conditions.R](https://github.com/fgcz/prolfqua/blob/main/tests/testthat/test-conditions.R#L12):

- G5.2 Appropriate error and warning behaviour of all functions should be explicitly demonstrated through tests. In particular,

- G5.2b Explicit tests should demonstrate conditions which trigger every one of those messages, and should compare the result with expected values.

Standards on line#7 of file [tests/testthat/test-convergence.R](https://github.com/fgcz/prolfqua/blob/main/tests/testthat/test-convergence.R#L7):

- RE3.3 Allow explicit setting of convergence thresholds, unless reasons against doing so are explicitly documented.* 

Standards on line#95 of file [tests/testthat/test-convergence.R](https://github.com/fgcz/prolfqua/blob/main/tests/testthat/test-convergence.R#L95):

- RE4.7 Where appropriate, convergence statistics* 

Standards on line#7 of file [tests/testthat/test-design-checks.R](https://github.com/fgcz/prolfqua/blob/main/tests/testthat/test-design-checks.R#L7):

- RE7.0 Tests with noiseless, exact relationships between predictor (independent) data.

- RE7.0a In particular, these tests should confirm ability to reject perfectly noiseless input data.

Standards on line#51 of file [tests/testthat/test-eda-output.R](https://github.com/fgcz/prolfqua/blob/main/tests/testthat/test-eda-output.R#L51):

- EA5.3 Column-based summary statistics should always indicate the `storage.mode`, `class`, or equivalent defining attribute of each column.* 

Standards on line#109 of file [tests/testthat/test-eda-output.R](https://github.com/fgcz/prolfqua/blob/main/tests/testthat/test-eda-output.R#L109):

- EA4.0 EDA Software should ensure all return results have types which are consistent with input types.* 

Standards on line#147 of file [tests/testthat/test-eda-output.R](https://github.com/fgcz/prolfqua/blob/main/tests/testthat/test-eda-output.R#L147):

- EA6.0 Return values from all functions should be tested, including tests for the following characteristics:

- EA6.0b Dimensions of tabular objects

- EA6.0d Classes or types of all columns contained within `data.frame`-type tabular objects 

Standards on line#197 of file [tests/testthat/test-eda-output.R](https://github.com/fgcz/prolfqua/blob/main/tests/testthat/test-eda-output.R#L197):

- EA6.1 The properties of graphical output from EDA software should be explicitly tested, for example via the [`vdiffr` package](https://github.com/r-lib/vdiffr) or equivalent.* 

Standards on line#274 of file [tests/testthat/test-facade-methods.R](https://github.com/fgcz/prolfqua/blob/main/tests/testthat/test-facade-methods.R#L274):

- RE7.3 Demonstrate and test expected behaviour when objects returned from regression software are submitted to the accessor methods of **RE4.2**--**RE4.7**.

Standards on line#6 of file [tests/testthat/test-input-validation.R](https://github.com/fgcz/prolfqua/blob/main/tests/testthat/test-input-validation.R#L6):

- G5.8b Data of unsupported types (e.g., character or complex numbers in for functions designed only for numeric data)

Standards on line#195 of file [tests/testthat/test-missing-nonfinite.R](https://github.com/fgcz/prolfqua/blob/main/tests/testthat/test-missing-nonfinite.R#L195):

- G5.3 For functions which are expected to return objects containing no missing (`NA`) or undefined (`NaN`, `Inf`) values, the absence of any such values in return objects should be explicitly tested.* 

Standards on line#11 of file [tests/testthat/test-noise-susceptibility.R](https://github.com/fgcz/prolfqua/blob/main/tests/testthat/test-noise-susceptibility.R#L11):

- G5.9 *Noise susceptibility tests** *Packages should test for expected stochastic behaviour, such as through the following conditions:

- G5.9a Adding trivial noise (for example, at the scale of `.Machine$double.eps`) to data does not meaningfully change results

- G5.9b Running under different random seeds or initial conditions does not meaningfully change results* 

Standards on line#11 of file [tests/testthat/test-recovery.R](https://github.com/fgcz/prolfqua/blob/main/tests/testthat/test-recovery.R#L11):

- G5.6 *Parameter recovery tests** *to test that the implementation produce expected results given data with known properties. For instance, a linear regression algorithm should return expected coefficient values for a simulated data set generated from a linear model.

- G5.6b Parameter recovery tests should be run with multiple random seeds when either data simulation or the algorithm contains a random component. (When long-running, such tests may be part of an extended, rather than regular, test suite; see G5.10-4.12, below).* 

- G5.7 *Algorithm performance tests** *to test that implementation performs as expected as properties of data change. For instance, a test may show that parameters approach correct estimates within tolerance as data size increases, or that convergence times decrease for higher convergence thresholds.

Standards on line#7 of file [tests/testthat/test-reference-implementations.R](https://github.com/fgcz/prolfqua/blob/main/tests/testthat/test-reference-implementations.R#L7):

- G5.0 Where applicable or practicable, tests should use standard data sets with known properties (for example, the [NIST Standard Reference Datasets](https://www.itl.nist.gov/div898/strd/), or data sets provided by other widely-used R packages).

Standards on line#377 of file [tests/testthat/test-tidyMS_plotting.R](https://github.com/fgcz/prolfqua/blob/main/tests/testthat/test-tidyMS_plotting.R#L377):

- EA5.0 Graphical presentation in EDA software should be as accessible as possible or practicable. In particular, EDA software should consider accessibility in terms of:

- EA5.0b Default colour schemes, which should be carefully constructed to ensure accessibility.

Standards on line#607 of file [tests/testthat/test-tidyMS_plotting.R](https://github.com/fgcz/prolfqua/blob/main/tests/testthat/test-tidyMS_plotting.R#L607):

- EA5.0a Typeface sizes, which should default to sizes which explicitly enhance accessibility

- EA5.1 Any explicit specifications of typefaces which override default values provided through other packages (including the `graphics` package) should consider accessibility* 

Standards on line#7 of file [tests/testthat/test-timing.R](https://github.com/fgcz/prolfqua/blob/main/tests/testthat/test-timing.R#L7):

- RE7.1a In particular, these tests should confirm that model fitting is at least as fast or (preferably) faster than testing with equivalent noisy data (see RE2.4b).* 

Standards on line#8 of file [tests/testthat/test-warnings.R](https://github.com/fgcz/prolfqua/blob/main/tests/testthat/test-warnings.R#L8):

- G5.2a Every message produced within R code by `stop()`, `warning()`, `message()`, or equivalent should be unique



---



## Standards with `srrstatsNA` tag



**Numbers of standards:**

-  EA :  2  /  34

-  G :  4  /  68

-  RE :  4  /  48

- Total : 10 / 150





### R directory



Standards on line#38 of file [R/srr-stats-eda.R](https://github.com/fgcz/prolfqua/blob/main/R/srr-stats-eda.R#L38):

- EA2.2b through setting an `attribute` on a table, `x`, of `attr(x, "index") <- <index_col_name>`.* 

- EA5.6 Any packages which internally bundle libraries used for dynamic visualization and which are also bundled in other, pre-existing R packages, should explain the necessity and advantage of re-bundling that library.* 

Standards on line#43 of file [R/srr-stats-standards.R](https://github.com/fgcz/prolfqua/blob/main/R/srr-stats-standards.R#L43):

- G2.14a error on missing data

- G5.11 Where extended tests require large data sets or other assets, these should be provided for downloading and fetched as part of the testing workflow.

- G5.11a When any downloads of additional data necessary for extended tests fail, the tests themselves should not fail, rather be skipped and implicitly succeed with an appropriate diagnostic message.

- G5.4c Where applicable, stored values may be drawn from published paper outputs when applicable and where code from original implementations is not available

- RE4.14 Where possible, values should also be provided for extrapolation or forecast *errors*.

- RE4.15 Sufficient documentation and/or testing should be provided to demonstrate that forecast errors, confidence intervals, or equivalent values increase with forecast horizons.* 

- RE6.3 Where a model object is used to generate a forecast (for example, through a `predict()` method), the default `plot` method should provide clear visual distinction between modelled (interpolated) and forecast (extrapolated) values.* 

- RE7.4 Extending directly from **RE4.15**, where appropriate, tests should demonstrate and confirm that forecast errors, confidence intervals, or equivalent values increase with forecast horizons.



---



