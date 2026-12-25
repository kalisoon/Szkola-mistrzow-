# Szkoła mistrzów

Aplikacja w przeglądarce: trening siłowy, trójbój, kettlebell, plyometria, sprint, izometria, Cindy, sen, dieta, woda, okno żywieniowe i pomiary ciała.

- Logowanie i reset hasła mailem przez Supabase (`config.js` zawiera tylko publiczny klucz *publishable*).
- Tabela danych: `supabase.sql` (każdy użytkownik widzi tylko swoje dane, RLS).
- Ranking kobiet i mężczyzn: `supabase-ranking.sql` (dobrowolny, pod pseudonimem).
- Hosting: GitHub Pages z gałęzi `main`.
- Zdjęcia ćwiczeń: free-exercise-db (domena publiczna). Biblioteka: supabase-js 2.121.0 (MIT) w `vendor/`.
