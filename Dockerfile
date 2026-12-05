FROM ghcr.io/astral-sh/uv:python3.13-alpine@sha256:8d426e70ae19a7def674e86256c2eab0771f079b613932431667b1552fb284f9

WORKDIR /code

COPY pyproject.toml uv.lock ./

# uv doesn't use pip, and scanners flag the packages the base image's pip vendors
RUN uv sync --locked && python -m pip uninstall -y pip

COPY . .

CMD ["uv", "run", "slack.py"]
