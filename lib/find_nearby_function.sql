-- Supabase SQL Editor에서 실행
-- 근처 흡연구역 찾기 함수 (radius 단위: 미터)
-- acos 인자는 부동소수 오차로 ±1을 넘으면 에러가 나므로 [-1, 1]로 보정

CREATE OR REPLACE FUNCTION find_nearby_areas(lat DECIMAL, lng DECIMAL, radius INTEGER)
RETURNS TABLE (
  id UUID,
  name VARCHAR,
  latitude DECIMAL,
  longitude DECIMAL,
  verification_count INTEGER,
  distance DECIMAL
) AS $$
BEGIN
  RETURN QUERY
  SELECT 
    sa.id,
    sa.name,
    sa.latitude,
    sa.longitude,
    sa.verification_count,
    (6371000 * acos(LEAST(1.0, GREATEST(-1.0,
      cos(radians(lat)) * cos(radians(sa.latitude)) * 
      cos(radians(sa.longitude) - radians(lng)) + 
      sin(radians(lat)) * sin(radians(sa.latitude))
    ))))::DECIMAL AS distance
  FROM smoking_areas sa
  WHERE (6371000 * acos(LEAST(1.0, GREATEST(-1.0,
    cos(radians(lat)) * cos(radians(sa.latitude)) * 
    cos(radians(sa.longitude) - radians(lng)) + 
    sin(radians(lat)) * sin(radians(sa.latitude))
  )))) < radius
  ORDER BY distance
  LIMIT 1;
END;
$$ LANGUAGE plpgsql;
