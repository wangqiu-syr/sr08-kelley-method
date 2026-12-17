# Sensitivity to misjudged reliability: results/sens_v1

Run 2026-12-11 23:42 to 2026-12-12 00:18 (35.4 min wall), 13 workers (parallel::detectCores() - 1), R version 4.5.1 (2025-06-13 ucrt).
Code: modules/me-kelley/R/me_kelley.R me_version 6; engine sr08-replication v1.1.0 (unchanged); run script runs/sens_v1.R.
Design: 3456 settings = 1,728 full_v1 settings (d1 = 0; kelley and contam; both err; both d models; rho .9-.6) x 2 bounds; 500 replications; J = 50; seed 2008 (engine), 2009 (ME); g2 = 0.
rho_used: 90% feldt interval for coefficient alpha, p = 10 items, N = 100 persons:

| rho | lower | upper |
| --- | --- | --- |
| 0.6 | 0.495 | 0.692 |
| 0.7 | 0.621 | 0.769 |
| 0.8 | 0.747 | 0.846 |
| 0.9 | 0.874 | 0.923 |

2026-12-11 23:42:58 start: 3456 settings, 13 workers (detectCores() - 1), R version 4.5.1 (2025-06-13 ucrt) 
2026-12-11 23:43:12 first 50 settings: 14.5 s (0.29 s per setting); projected total for 3456 settings: 16.7 min 
2026-12-11 23:43:20 done through id 64 
2026-12-11 23:43:40 done through id 128 
2026-12-11 23:44:01 done through id 192 
2026-12-11 23:44:22 done through id 256 
2026-12-11 23:44:41 done through id 320 
2026-12-11 23:45:05 done through id 384 
2026-12-11 23:45:30 done through id 448 
2026-12-11 23:46:02 done through id 512 
2026-12-11 23:46:35 done through id 576 
2026-12-11 23:47:08 done through id 640 
2026-12-11 23:47:40 done through id 704 
2026-12-11 23:48:13 done through id 768 
2026-12-11 23:48:43 done through id 832 
2026-12-11 23:49:16 done through id 896 
2026-12-11 23:49:53 done through id 960 
2026-12-11 23:50:27 done through id 1024 
2026-12-11 23:51:00 done through id 1088 
2026-12-11 23:51:36 done through id 1152 
2026-12-11 23:52:07 done through id 1216 
2026-12-11 23:52:37 done through id 1280 
2026-12-11 23:53:07 done through id 1344 
2026-12-11 23:53:57 done through id 1408 
2026-12-11 23:54:41 done through id 1472 
2026-12-11 23:55:30 done through id 1536 
2026-12-11 23:56:21 done through id 1600 
2026-12-11 23:57:12 done through id 1664 
2026-12-11 23:57:58 done through id 1728 
2026-12-11 23:59:04 done through id 1792 
2026-12-11 23:59:52 done through id 1856 
2026-12-12 00:00:43 done through id 1920 
2026-12-12 00:01:25 done through id 1984 
2026-12-12 00:02:13 done through id 2048 
2026-12-12 00:02:58 done through id 2112 
2026-12-12 00:03:44 done through id 2176 
2026-12-12 00:04:29 done through id 2240 
2026-12-12 00:05:12 done through id 2304 
2026-12-12 00:05:49 done through id 2368 
2026-12-12 00:06:31 done through id 2432 
2026-12-12 00:07:10 done through id 2496 
2026-12-12 00:07:54 done through id 2560 
2026-12-12 00:08:33 done through id 2624 
2026-12-12 00:09:19 done through id 2688 
2026-12-12 00:10:07 done through id 2752 
2026-12-12 00:10:55 done through id 2816 
2026-12-12 00:11:41 done through id 2880 
2026-12-12 00:12:28 done through id 2944 
2026-12-12 00:13:15 done through id 3008 
2026-12-12 00:14:04 done through id 3072 
2026-12-12 00:14:46 done through id 3136 
2026-12-12 00:15:33 done through id 3200 
2026-12-12 00:16:13 done through id 3264 
2026-12-12 00:16:54 done through id 3328 
2026-12-12 00:17:38 done through id 3392 
2026-12-12 00:18:24 done through id 3456 
2026-12-12 00:18:24 finished in 35.4 min 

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
