@echo off
curl "https://app.promptopinion.ai/api/published-marketplace/mcp-servers?authType=All&page=1&pageCount=30" ^
  -H "Accept: application/json, text/plain, */*" ^
  -H "Accept-Language: en-GB,en-US;q=0.9,en;q=0.8,hi;q=0.7" ^
  -H "Connection: keep-alive" ^
  -b "ext_name=ojplmecpdpgccookcobabopnaifgidhf; .AspNetCore.Antiforgery.RtGCWVXC8-4=CfDJ8OeNKcqNhZBNlLa9hdTXdKu3TDCdvnLNTU79EKOjs3N8-3W6uQNKG3KgXqKp_MXsw4t3Uerw56ZAMznWkFuny410qmPdsrenafChI1cl3g-dIugMlqqkKZklwe5IoebzmfkDeKcceLdobQw2eSvE0hQ; .AspNetCore.Identity.Application=CfDJ8OeNKcqNhZBNlLa9hdTXdKvN3Lgipq20UIX0058dLvusC2RcWS6-jR7hC2551yQks8A-uD8VvUwKg09HAUsDR4jBzGiJTT0oLyN8aDFlHpWGZBpEuGMCuEdS_Bc7FRCJbO1ndYdvfzfdto5gdNCa3Fv_jffaTq0TeXzvkiOsswCbROvjDbPIkYkJH8aXWgZJ3xQUX56LRrDAGv9O8f1zJdf3G8EfTot1pys8tDHGHFBYDoJ9p04BGzOveQYvruAIRkpJkCN68SJPkyM6XU38otG6jtoXLW1H_xKB8ZYqD_twBUDgE4nnkBgUc0JcktXrDNfncYasuvjpbK8qyFpgnrHAitRo50sPg_YQj9Ic7u3_klO2WIxuIm33_zqLbYTChRIiuGPL1VO5Em1Vdkp8MKkuEbV0lRku6ofUfsQrrIwqK49StNHQwSzxEMaBzjjWCmh8xyv8DjWox4REx-YKvtUd9b2aZUn6EcpQd71AdprxiYU0VHBYAMH2WA8j9XmCv3YhUtFRo2UUjb-m3fTpDvbXAOtDPO2IViayCqdXDWlsjZ3ugwo3PAgbw_Gv9QyE-IZRUXpizHTLAbYSyRYaySDUR90Wf-77bZp4nsi_Pk-nrT6Z7vlyWh8I4Za_28fX59_uImn1M6VT-wOAvR5EJxMeY6HkFbiI3pYU134gNkQ7nfv7xkDrC8WbZVUf04qxJNjxGLpcILgNCpqBH7wW_7nOMMlOuyUSyIqt9-h4zsi4XMUS87AmEDKu29qgA-msRVdjKGNL0P4SfiBmBZBDwv4eWDv2e8OUgLGia9Vlv3kfFlfGFzk6d_Q0kYVcB5_3cQGNP7T901TGU0oAnUKqq3egY-4BsBxqbRox3fZj_umg-k3ADQnjZSeh5zGO7lcd5cQw3nkdikf4wKMSsc2UsZY9H7u_EOtBB_myjzEiHH3rpKk0UpM5x-Ri7hvAx5HljwwtYg_AWq5WlsUj5zO5JOF6RqJRf9LQT4Y1z4w_Y6UnzbMbNdV5CewgjdrJp6VY9sTFSUgNd5YI2H8cb7o1halP_yweYNmOnwwrtccRn3LRxiUCybq5owN3jfFZRhhm4q-gVdV6CyctFEmfTyTGYzc; App.UD=%%7B%%22id%%22%%3A%%22019d620e-bbca-7152-8bfa-54adf11e74fc%%22%%2C%%22firstName%%22%%3A%%22Yajush%%22%%2C%%22lastName%%22%%3A%%22Sharma%%22%%2C%%22email%%22%%3A%%22yajushsharma12%%40gmail.com%%22%%2C%%22role%%22%%3A%%22User%%22%%7D; XSRF-TOKEN=CfDJ8OeNKcqNhZBNlLa9hdTXdKtZXcB0tixsqzeVv-pzrQImkDT4M_M02OgJFQ30gqtw9b4HHll3gy3aNAWDsPP4nZAxfHWSZs8PqjcAESDlBkJ4gePV2W5L3HUXH-JpRHbGl8DNK45sNEAhtGPSFEmJu0Ow1-_cXaqwTDvNAJZYLG_FsTF_h5HuOqy5y59qh6dzPg" ^
  -H "Referer: https://app.promptopinion.ai/marketplace" ^
  -H "Sec-Fetch-Dest: empty" ^
  -H "Sec-Fetch-Mode: cors" ^
  -H "Sec-Fetch-Site: same-origin" ^
  -H "User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36" ^
  -H "X-XSRF-TOKEN: CfDJ8OeNKcqNhZBNlLa9hdTXdKtZXcB0tixsqzeVv-pzrQImkDT4M_M02OgJFQ30gqtw9b4HHll3gy3aNAWDsPP4nZAxfHWSZs8PqjcAESDlBkJ4gePV2W5L3HUXH-JpRHbGl8DNK45sNEAhtGPSFEmJu0Ow1-_cXaqwTDvNAJZYLG_FsTF_h5HuOqy5y59qh6dzPg" ^
  -H "sec-ch-ua: \"Not(A:Brand\";v=\"8\", \"Chromium\";v=\"144\", \"Google Chrome\";v=\"144\"" ^
  -H "sec-ch-ua-mobile: ?0" ^
  -H "sec-ch-ua-platform: \"Windows\"" > mcp_marketplace_data.json
