-- Ejercicio 06 
-- ANGEL GABRIEL CHAVEZ OTZOY
-- 24248
-- 06 / 02 / 2026

-- setup.sql

SELECT 'CREATE DATABASE ejercicio0601'
WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = 'ejercicio0601')\gexec

SELECT 'CREATE DATABASE ejercicio0602'
WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = 'ejercicio0602')\gexec

SELECT 'CREATE DATABASE ejercicio0603'
WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = 'ejercicio0603')\gexec