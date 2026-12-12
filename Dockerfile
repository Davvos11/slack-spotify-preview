FROM ghcr.io/astral-sh/uv:python3.13-alpine@sha256:89c09631e3511a593475fcf7c2e1605c0112319a726c32657854088b095fb3b9

WORKDIR /code

COPY pyproject.toml uv.lock ./

# uv doesn't use pip, and scanners flag the packages the base image's pip vendors
RUN uv sync --locked && python -m pip uninstall -y pip

COPY . .

CMD ["uv", "run", "slack.py"]
