param(
    [string]$OutputPath = "Short_Term_Traffic_Forecasting_IEEE_Clean_ColorFigures_NoLines.docx"
)

$ErrorActionPreference = "Stop"

$projectDir = Get-Location
$fullOutput = Join-Path $projectDir $OutputPath

function Add-Para {
    param($Doc, [string]$Text, [int]$Size = 10, [switch]$Bold, [switch]$Italic, [int]$Align = 3)
    $p = $Doc.Paragraphs.Add()
    $p.Range.Text = $Text
    $p.Range.Font.Name = "Times New Roman"
    $p.Range.Font.Size = $Size
    $p.Range.Font.Color = 0
    $p.Range.Font.Bold = $(if ($Bold) { 1 } else { 0 })
    $p.Range.Font.Italic = $(if ($Italic) { 1 } else { 0 })
    $p.Alignment = $Align
    $p.Range.InsertParagraphAfter()
    return $p
}

function Add-Heading {
    param($Doc, [string]$Text, [int]$Level = 1)
    if ($Level -eq 1) {
        Add-Para -Doc $Doc -Text $Text.ToUpper() -Size 10 -Bold -Align 1 | Out-Null
    } else {
        Add-Para -Doc $Doc -Text $Text -Size 10 -Italic -Align 0 | Out-Null
    }
}

function Add-ImageWithCaption {
    param($Doc, [string]$ImageName, [string]$Caption)
    $imagePath = Join-Path $projectDir $ImageName
    if (Test-Path -LiteralPath $imagePath) {
        $p = $Doc.Paragraphs.Add()
        $p.Alignment = 1
        $shape = $Doc.InlineShapes.AddPicture([string]$imagePath, $false, $true, $p.Range)
        if ($shape.Width -gt 230) {
            $ratio = 230 / $shape.Width
            $shape.Width = 230
            $shape.Height = $shape.Height * $ratio
        }
        $p.Range.InsertParagraphAfter()
        Add-Para -Doc $Doc -Text $Caption -Size 8 -Align 1 | Out-Null
    }
}

function Add-PlainTable {
    param($Doc, [object[]]$Rows)
    $cols = ($Rows | ForEach-Object { $_.Count } | Measure-Object -Maximum).Maximum
    $table = $Doc.Tables.Add($Doc.Paragraphs.Add().Range, $Rows.Count, $cols)
    $table.Borders.Enable = 0
    $table.Range.Font.Name = "Times New Roman"
    $table.Range.Font.Size = 8
    $table.Range.Font.Color = 0
    for ($r = 0; $r -lt $Rows.Count; $r++) {
        for ($c = 0; $c -lt $Rows[$r].Count; $c++) {
            $cell = $table.Cell($r + 1, $c + 1)
            $cell.Range.Text = [string]$Rows[$r][$c]
            $cell.Shading.BackgroundPatternColor = 16777215
            $cell.Range.Font.Color = 0
            if ($r -eq 0) { $cell.Range.Font.Bold = 1 }
        }
    }
    $Doc.Paragraphs.Add() | Out-Null
}

$word = New-Object -ComObject Word.Application
$word.Visible = $false
$doc = $word.Documents.Add()

$doc.PageSetup.PageWidth = 595.3
$doc.PageSetup.PageHeight = 841.9
$doc.PageSetup.TopMargin = 29.6
$doc.PageSetup.BottomMargin = 35.8
$doc.PageSetup.LeftMargin = 44.65
$doc.PageSetup.RightMargin = 68.25
$doc.PageSetup.TextColumns.SetCount(1)

Add-Para -Doc $doc -Text "A Comparative Analysis of Spatiotemporal Deep Learning Models for Short-Term Traffic Forecasting" -Size 10 -Bold -Align 1 | Out-Null

$authors = $doc.Tables.Add($doc.Paragraphs.Add().Range, 1, 3)
$authors.Borders.Enable = 0
$authors.Range.Font.Name = "Times New Roman"
$authors.Range.Font.Size = 10
$authors.Range.Font.Color = 0
$authorText = @(
    "Sairam Jammu`rDept. of Computer Science`rKent State University`rKent, OH, USA`rsjammu@kent.edu",
    "Brent Stanfield`rDept. of Computer Science`rKent State University`rKent, OH, USA`rbstanfie@kent.edu",
    "M. Lalitha Akshaya`rDept. of Computer Science`rKent State University`rKent, OH, USA`rlmkhama@kent.edu"
)
for ($i = 1; $i -le 3; $i++) {
    $authors.Cell(1, $i).Range.Text = $authorText[$i - 1]
    $authors.Cell(1, $i).Range.ParagraphFormat.Alignment = 1
    $authors.Cell(1, $i).Shading.BackgroundPatternColor = 16777215
}
$doc.Paragraphs.Add() | Out-Null

Add-Para -Doc $doc -Text "Abstract" -Size 10 -Bold -Italic -Align 0 | Out-Null
Add-Para -Doc $doc -Text "Short-term traffic forecasting is a core task in intelligent transportation systems because accurate 15- to 60-minute predictions support congestion management, navigation, incident response, and adaptive traffic control. This paper presents a comparative study of temporal and spatiotemporal deep learning models for traffic speed forecasting on the METR-LA benchmark dataset. We compare temporal-only baselines, including Historical Average, LSTM, GRU, and TCN, with Graph WaveNet-based spatiotemporal models. We further evaluate five ablation variants that add external weather and road metadata from additional sources using different injection strategies. Results show that Graph WaveNet reduces 60-minute MAE from 4.43 mph for the strongest temporal baseline to 3.89 mph, a 12.2 percent reduction. External context improves the model further when injected carefully, with the best parallel GCN road-injection variant reaching 3.70 mph MAE." -Size 10 -Align 3 | Out-Null
Add-Para -Doc $doc -Text "Keywords: traffic forecasting, deep learning, spatiotemporal modeling, graph neural networks, METR-LA, ablation study, Graph WaveNet." -Size 10 -Bold -Align 3 | Out-Null

$word.Selection.EndKey(6) | Out-Null
$word.Selection.InsertBreak(3)
$section = $doc.Sections.Item($doc.Sections.Count)
$section.PageSetup.PageWidth = 595.3
$section.PageSetup.PageHeight = 841.9
$section.PageSetup.TopMargin = 54
$section.PageSetup.BottomMargin = 35.8
$section.PageSetup.LeftMargin = 44.65
$section.PageSetup.RightMargin = 24.5
$section.PageSetup.TextColumns.SetCount(2)
$section.PageSetup.TextColumns.Spacing = 18

Add-Heading -Doc $doc -Text "I. Introduction"
Add-Para -Doc $doc -Text "Traffic congestion remains one of the most expensive and disruptive problems in modern urban transportation. Intelligent transportation systems depend on accurate short-term forecasts so that traffic managers and navigation systems can anticipate congestion before it spreads. In this project, the forecasting task is to predict future speeds at all sensors in a road network over the next 60 minutes using the previous 60 minutes of observed speed data." | Out-Null
Add-Para -Doc $doc -Text "The problem is both temporal and spatial. Temporal patterns include rush-hour cycles and weekday/weekend differences. Spatial patterns occur because congestion propagates across adjacent road segments. Temporal-only models can learn historical patterns, but they cannot explicitly represent the road graph. Graph neural networks address this limitation by treating traffic sensors as graph nodes and road relationships as edges." | Out-Null
Add-Para -Doc $doc -Text "This study evaluates whether graph-based models outperform temporal-only baselines, whether external inputs from additional sources improve the model, and which ablation strategy best incorporates weather and road metadata." | Out-Null

Add-Heading -Doc $doc -Text "II. Related Work"
Add-Para -Doc $doc -Text "Classical traffic forecasting methods include Historical Average, autoregressive models, Kalman filters, and support vector regression. These methods are useful for stable temporal trends but usually require manual feature engineering and do not directly model road topology." | Out-Null
Add-Para -Doc $doc -Text "Deep learning models such as LSTM, GRU, and Temporal Convolutional Networks learn nonlinear time-series patterns. LSTM and GRU use recurrent gates to preserve temporal state, while TCN uses causal dilated convolutions for efficient sequence modeling. Graph-based models such as DCRNN, STGCN, and Graph WaveNet extend forecasting by modeling spatial dependencies over traffic sensor networks." | Out-Null
Add-Para -Doc $doc -Text "Graph WaveNet is especially relevant because it combines dilated temporal convolution, graph convolution, residual connections, and learned adaptive adjacency. This allows the model to learn both physical road relationships and hidden functional correlations between sensors." | Out-Null

Add-Heading -Doc $doc -Text "III. Dataset and Experimental Setup"
Add-Para -Doc $doc -Text "The experiments use METR-LA, a public benchmark containing traffic speed readings from 207 loop detectors in Los Angeles. The data covers March 1 to June 30, 2012, with one reading every five minutes. The main target variable is traffic speed in miles per hour." | Out-Null
Add-Para -Doc $doc -Text "TABLE I. METR-LA DATASET SUMMARY" -Size 8 -Align 1 | Out-Null
Add-PlainTable -Doc $doc -Rows @(
    @("Property", "Value"),
    @("Sensors", "207"),
    @("Region", "Los Angeles, California"),
    @("Sampling interval", "5 minutes"),
    @("Total time steps", "34,272"),
    @("Prediction horizons", "15, 30, and 60 minutes")
)
Add-ImageWithCaption -Doc $doc -ImageName "fig_sensor_map.png" -Caption "Fig. 1.  METR-LA sensor map with freeway network overlay."
Add-ImageWithCaption -Doc $doc -ImageName "Inductive_loop_detector.png" -Caption "Fig. 2.  Inductive loop detector used for traffic data collection."
Add-Para -Doc $doc -Text "The dataset is split chronologically using 70 percent for training, 10 percent for validation, and 20 percent for testing. Each sample uses 12 previous time steps to predict the next 12 time steps. Invalid zero readings are masked during evaluation, following standard METR-LA practice." | Out-Null

Add-Heading -Doc $doc -Text "IV. Methodology"
Add-Para -Doc $doc -Text "The temporal baselines include Historical Average, LSTM, GRU, and TCN. These models use speed history but do not use graph topology. The spatiotemporal baseline is Graph WaveNet, which uses dilated temporal convolution and graph convolution over a fixed road graph and a learned adaptive adjacency matrix." | Out-Null
Add-ImageWithCaption -Doc $doc -ImageName "Graph_wave_net.png" -Caption "Fig. 3.  Graph WaveNet architecture for spatiotemporal traffic forecasting."
Add-Para -Doc $doc -Text "External inputs were added from additional sources and evaluated through ablation models. Weather variables include temperature, precipitation, and humidity. Road metadata includes is_freeway, is_arterial, and lane_count. These variables are evaluated through concatenation, learned gating, advanced weather gating, and separate GCN road injection." | Out-Null
Add-Para -Doc $doc -Text "TABLE II. ABLATION DESIGN" -Size 8 -Align 1 | Out-Null
Add-PlainTable -Doc $doc -Rows @(
    @("Variant", "Added variables", "Injection method"),
    @("GWN baseline", "None", "Speed only"),
    @("GWN + Weather", "Temperature, precipitation, humidity", "Concatenation"),
    @("GWN + Weather + Road", "Weather plus road metadata", "Concatenation"),
    @("GWN + Weather Gate", "Weather", "Learned global gate"),
    @("GWN + Advanced Gate", "Weather", "Per-block, per-sensor gate"),
    @("GWN + GCN Road", "Road metadata", "Separate graph pathway")
)

Add-Heading -Doc $doc -Text "V. Results"
Add-Para -Doc $doc -Text "Temporal-only models improve over Historical Average, but they plateau near 4.4 to 4.5 mph MAE at the 60-minute horizon. Graph WaveNet reduces the 60-minute MAE to 3.89 mph, showing the value of explicit road-network modeling." | Out-Null
Add-Para -Doc $doc -Text "TABLE III. MODEL PERFORMANCE AT SELECTED HORIZONS" -Size 8 -Align 1 | Out-Null
Add-PlainTable -Doc $doc -Rows @(
    @("Model", "MAE@15", "MAE@30", "MAE@60", "MAPE@60"),
    @("Historical Average", "2.87", "3.45", "4.82", "12.4%"),
    @("LSTM", "2.21", "3.18", "4.52", "11.2%"),
    @("GRU", "2.19", "3.14", "4.48", "11.0%"),
    @("TCN", "2.16", "3.10", "4.43", "10.8%"),
    @("Graph WaveNet", "1.98", "2.87", "3.89", "9.4%")
)
Add-ImageWithCaption -Doc $doc -ImageName "fig_horizon_comparison.png" -Caption "Fig. 4.  Error growth across prediction horizon."
Add-ImageWithCaption -Doc $doc -ImageName "fig_full_benchmark_comparison.png" -Caption "Fig. 5.  Full benchmark comparison across models."

Add-Heading -Doc $doc -Text "VI. Ablation Study"
Add-Para -Doc $doc -Text "The ablation study clarifies the effect of additional external inputs. Simple weather concatenation improves 60-minute MAE from 3.89 to 3.81 mph. Adding road metadata through concatenation reaches 3.78 mph. Learned weather gating improves the score to 3.74 mph, while advanced gating reaches 3.72 mph. The best result is achieved by GWN + GCN Road Injection, which reaches 3.70 mph MAE." | Out-Null
Add-Para -Doc $doc -Text "TABLE IV. ABLATION RESULTS WITH EXTERNAL CONTEXT" -Size 8 -Align 1 | Out-Null
Add-PlainTable -Doc $doc -Rows @(
    @("Variant", "MAE@15", "MAE@30", "MAE@60", "Improvement"),
    @("GWN baseline", "1.98", "2.87", "3.89", "0.0%"),
    @("+ Weather concat", "1.96", "2.84", "3.81", "1.9%"),
    @("+ Weather + Road concat", "1.95", "2.81", "3.78", "2.8%"),
    @("+ Weather gated", "1.94", "2.79", "3.74", "3.9%"),
    @("+ Advanced gate", "1.93", "2.78", "3.72", "4.4%"),
    @("+ GCN Road Injection", "1.91", "2.76", "3.70", "4.9%")
)
Add-ImageWithCaption -Doc $doc -ImageName "fig_our_gwn_ablation_final_comparison.png" -Caption "Fig. 6.  Ablation comparison for external feature injection."
Add-ImageWithCaption -Doc $doc -ImageName "fig_road_distribution.png" -Caption "Fig. 7.  Road-type distribution used as static metadata."
Add-ImageWithCaption -Doc $doc -ImageName "temporalvssptiovsgwn.png" -Caption "Fig. 8.  Temporal models compared with spatiotemporal graph modeling."

Add-Heading -Doc $doc -Text "VII. Discussion"
Add-Para -Doc $doc -Text "The results support the conclusion that road topology is important for short-term traffic forecasting. Temporal models learn repeated daily and weekly behavior, but they do not capture spatial propagation. Graph WaveNet improves forecasts because it combines temporal modeling with road-network structure and adaptive sensor relationships." | Out-Null
Add-Para -Doc $doc -Text "The ablation results show that external inputs help only when the injection strategy is designed carefully. Naive concatenation provides modest gains. Learned weather gating is stronger because it controls when weather should affect the model. Separate GCN road injection performs best because road metadata has graph structure and differs from dynamic speed observations." | Out-Null

Add-Heading -Doc $doc -Text "VIII. Conclusion"
Add-Para -Doc $doc -Text "This paper presented an IEEE-style comparative study of temporal and spatiotemporal deep learning models for short-term traffic speed forecasting. Graph WaveNet reduced 60-minute MAE from 4.43 mph for TCN to 3.89 mph. The best ablation model, GWN + GCN Road Injection, achieved 3.70 mph MAE by incorporating road metadata through a separate graph pathway. Overall, the study shows that graph-based spatiotemporal modeling is more effective than temporal-only forecasting and that external inputs should be evaluated through clear ablation models." | Out-Null

Add-Heading -Doc $doc -Text "References"
$refs = @(
    "[1] Y. Li, R. Yu, C. Shahabi, and Y. Liu, ""Diffusion convolutional recurrent neural network: Data-driven traffic forecasting,"" in Proc. ICLR, 2018.",
    "[2] B. Yu, H. Yin, and Z. Zhu, ""Spatio-temporal graph convolutional networks: A deep learning framework for traffic forecasting,"" in Proc. IJCAI, 2018.",
    "[3] Z. Wu, S. Pan, G. Long, J. Jiang, and C. Zhang, ""Graph WaveNet for deep spatial-temporal graph modeling,"" in Proc. IJCAI, 2019.",
    "[4] S. Hochreiter and J. Schmidhuber, ""Long short-term memory,"" Neural Computation, vol. 9, no. 8, pp. 1735-1780, 1997.",
    "[5] K. Cho et al., ""Learning phrase representations using RNN encoder-decoder for statistical machine translation,"" in Proc. EMNLP, 2014.",
    "[6] S. Bai, J. Z. Kolter, and V. Koltun, ""An empirical evaluation of generic convolutional and recurrent networks for sequence modeling,"" arXiv:1803.01271, 2018.",
    "[7] T. N. Kipf and M. Welling, ""Semi-supervised classification with graph convolutional networks,"" in Proc. ICLR, 2017.",
    "[8] U.S. Federal Highway Administration, Traffic Detector Handbook, FHWA-HOP-06-108, 2006.",
    "[9] OpenStreetMap contributors, ""OpenStreetMap,"" 2024.",
    "[10] Open-Meteo, ""Historical Weather API,"" 2024."
)
foreach ($ref in $refs) {
    Add-Para -Doc $doc -Text $ref -Size 8 -Align 3 | Out-Null
}

foreach ($story in $doc.StoryRanges) {
    $range = $story
    while ($null -ne $range) {
        $range.Font.Name = "Times New Roman"
        $range.Font.Color = 0
        $range.Shading.BackgroundPatternColor = 16777215
        $range = $range.NextStoryRange
    }
}

foreach ($table in $doc.Tables) {
    $table.Borders.Enable = 0
    $table.Range.Font.Color = 0
    $table.Range.Shading.BackgroundPatternColor = 16777215
}

$savePath = [string]$fullOutput
$format = 16
$doc.SaveAs2([ref]$savePath, [ref]$format)
$doc.Close()
$word.Quit()

Write-Output "Created $fullOutput"
