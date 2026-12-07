-- Which countries have the highest number of whisky awards?

SELECT m.country, COUNT(a.award_id) AS total_awards
FROM whisky_master m
INNER JOIN whisky_awards a ON m.whisky_id = a.whisky_id
GROUP BY m.country
ORDER BY total_awards DESC
LIMIT 3;

/*
FINDINGS:
1. Scotland (3,956)
2. India (2,034)
3. USA (2,026)
*/


-- Which three whisky brands have the highest average customer ratings, considering only brands with at least five customer reviews?

SELECT m.brand_name, ROUND(AVG(rating), 3) AS average_rating
FROM whisky_master m
INNER JOIN whisky_reviews r ON m.whisky_id = r.whisky_id
GROUP BY m.brand_name
HAVING COUNT(r.review_id) >= 5
ORDER BY average_rating DESC
LIMIT 3;

/*
The top 3 brands with the highest average customer ratings are:

FINDINGS:
1. Paul John (3.98)
2. Macallan (3.979)
3. Glenfiddich (3.975)
*/


-- What countries have the highest average whisky rarity scores ?

SELECT m.country, ROUND(AVG(c.rarity_score), 2) AS average_rarity_score, COUNT(c.collectible_id) AS total_collectibles
FROM whisky_master m
INNER JOIN whisky_collectibles c ON m.whisky_id = c.whisky_id
GROUP BY m.country
HAVING total_collectibles >= 3
ORDER BY average_rarity_score DESC
LIMIT 5;

/*
FINDINGS:
1. USA (51.16)
2. Japan (50.74)
3. Scotland (50.49)
4. India (50.29)
*/


-- Which 3 award-winning whiskies have the highest average customer ratings, and how many awards has each won?

SELECT m.whisky_id, m.brand_name, ROUND(AVG(r.rating), 3) AS average_rating, COUNT(DISTINCT a.award_id) AS number_of_awards
FROM whisky_master m
INNER JOIN whisky_awards a ON m.whisky_id = a.whisky_id
INNER JOIN whisky_reviews r ON m.whisky_id = r.whisky_id
GROUP BY m.whisky_id, m.brand_name
HAVING number_of_awards >= 1
ORDER BY average_rating DESC
LIMIT 3;

/*
FINDINGS:
1.  W04716, Ardbeg, 4.85, 1 award
2. W00014, Glenfiddich, 4.8, 1 award
3. W02268, Macallan, 4.8, 1 award
*/


-- What flavor families have the highest average sweetness score ?

SELECT flavor_family, ROUND(AVG(sweetness_score), 2) AS average_sweetness_score, COUNT(whisky_id) AS amount_of_whiskies
FROM whisky_flavor_profiles
GROUP BY flavor_family
HAVING COUNT(whisky_id) >= 5
ORDER BY average_sweetness_score DESC
LIMIT 5;


/*
FINDINGS:
1. Malt & Honey (5.16)
2. Fresh Fruit & Vanilla (5.02)
3. Rich & Peaty (5.01)
4. Maritime & Smoky (4.99)
5. Dried Fruit & Nut (4.95)
*/