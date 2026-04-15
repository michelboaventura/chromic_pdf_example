# ChromicPdfExample

To test the issue you'll had to run chrome on a docker container with:

```bash
 docker run  --rm -p 9222:9222       \
  zenika/alpine-chrome:114           \
  --no-sandbox                       \
  --headless                         \
  --remote-debugging-port=9222       \
  --remote-debugging-address=0.0.0.0
```

Then start the application with `iex -S mix`.
