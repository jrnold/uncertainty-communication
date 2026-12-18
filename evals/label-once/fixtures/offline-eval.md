# Recommender offline evaluation

## Method

Each model ranks items for 2,000 held-out users, scored by NDCG@10. Intervals resample the users with
replacement, 1,000 times. Latency is the mean and standard deviation over 10,000 requests.

## Results

Model A scores 0.412 (95% bootstrap interval 0.398 to 0.426) on NDCG@10. Model B scores 0.437 (95% bootstrap
interval 0.421 to 0.452), and Model C scores 0.405 (95% bootstrap interval 0.390 to 0.419). B's lead over A is
0.025 (95% bootstrap interval 0.014 to 0.036), and its lead over C is 0.032 (95% bootstrap interval 0.019 to
0.045).

For a single user, B's NDCG@10 varies far more: it falls between 0.12 and 0.81 (80% prediction interval).

B is slower: 57 ± 9 ms per request, against 41 ± 6 ms for A.

Figure 1: NDCG@10 by model. Points are the scores on all 2,000 users; error bars are 95% bootstrap intervals.
