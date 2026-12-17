# Sensitivity to misjudged reliability, C2 at T (g2 = 1): results/sens_v1/g2_1

Run 2026-12-12 00:19 to 2026-12-12 00:58 (39.2 min wall), 13 workers (parallel::detectCores() - 1), R version 4.5.1 (2025-06-13 ucrt).
Code: modules/me-kelley/R/me_kelley.R me_version 6; engine sr08-replication v1.1.0 (unchanged); run script runs/sens_v1.R.
Design: 3456 settings = 1,728 full_v1 settings (d1 = 0; kelley and contam; both err; both d models; rho .9-.6) x 2 bounds; 500 replications; J = 50; seed 2008 (engine), 2009 (ME); g2 = 1.
rho_used: 90% feldt interval for coefficient alpha, p = 10 items, N = 100 persons:

| rho | lower | upper |
| --- | --- | --- |
| 0.6 | 0.495 | 0.692 |
| 0.7 | 0.621 | 0.769 |
| 0.8 | 0.747 | 0.846 |
| 0.9 | 0.874 | 0.923 |

2026-12-12 00:19:45 start: 3456 settings, 13 workers (detectCores() - 1), R version 4.5.1 (2025-06-13 ucrt) 
2026-12-12 00:20:11 first 50 settings: 25.6 s (0.51 s per setting); projected total for 3456 settings: 29.5 min 
2026-12-12 00:20:25 done through id 64 
2026-12-12 00:21:04 done through id 128 
2026-12-12 00:21:40 done through id 192 
2026-12-12 00:22:22 done through id 256 
2026-12-12 00:23:03 done through id 320 
2026-12-12 00:23:42 done through id 384 
2026-12-12 00:24:23 done through id 448 
2026-12-12 00:25:08 done through id 512 
2026-12-12 00:25:56 done through id 576 
2026-12-12 00:26:46 done through id 640 
2026-12-12 00:27:30 done through id 704 
2026-12-12 00:28:15 done through id 768 
2026-12-12 00:28:57 done through id 832 
2026-12-12 00:29:45 done through id 896 
2026-12-12 00:30:30 done through id 960 
2026-12-12 00:31:13 done through id 1024 
2026-12-12 00:31:56 done through id 1088 
2026-12-12 00:32:41 done through id 1152 
2026-12-12 00:33:21 done through id 1216 
2026-12-12 00:34:03 done through id 1280 
2026-12-12 00:34:43 done through id 1344 
2026-12-12 00:35:27 done through id 1408 
2026-12-12 00:36:06 done through id 1472 
2026-12-12 00:36:49 done through id 1536 
2026-12-12 00:37:37 done through id 1600 
2026-12-12 00:38:23 done through id 1664 
2026-12-12 00:39:09 done through id 1728 
2026-12-12 00:39:55 done through id 1792 
2026-12-12 00:40:40 done through id 1856 
2026-12-12 00:41:26 done through id 1920 
2026-12-12 00:42:09 done through id 1984 
2026-12-12 00:42:53 done through id 2048 
2026-12-12 00:43:35 done through id 2112 
2026-12-12 00:44:21 done through id 2176 
2026-12-12 00:45:05 done through id 2240 
2026-12-12 00:45:52 done through id 2304 
2026-12-12 00:46:32 done through id 2368 
2026-12-12 00:47:14 done through id 2432 
2026-12-12 00:47:55 done through id 2496 
2026-12-12 00:48:41 done through id 2560 
2026-12-12 00:49:22 done through id 2624 
2026-12-12 00:50:01 done through id 2688 
2026-12-12 00:50:45 done through id 2752 
2026-12-12 00:51:34 done through id 2816 
2026-12-12 00:52:20 done through id 2880 
2026-12-12 00:53:06 done through id 2944 
2026-12-12 00:53:48 done through id 3008 
2026-12-12 00:54:32 done through id 3072 
2026-12-12 00:55:14 done through id 3136 
2026-12-12 00:55:57 done through id 3200 
2026-12-12 00:56:36 done through id 3264 
2026-12-12 00:57:28 done through id 3328 
2026-12-12 00:58:14 done through id 3392 
2026-12-12 00:58:56 done through id 3456 
2026-12-12 00:58:56 finished in 39.2 min 

## Counts

| item | n |
| --- | --- |
| settings | 3456 |
| checkpoints | 3456 |
| available | 3240 |
| not available (contamination impossible at rho_used) | 216 |
| no added noise (contam = kelley) | 576 |
| error lines in progress.log | 0 |

Error lines:

    (none)

Files: settings_summary.csv.gz (committed); setting_XXXXX.rds checkpoints with every replication's row (not in git).
