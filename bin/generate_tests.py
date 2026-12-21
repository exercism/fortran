#!/usr/bin/env python3

"""Test generator v1."""

import datetime
import json
import pathlib
import re
import shlex
import textwrap

import generator_lib
import jinja2


def update_test_case(case: dict, groups: list[str]) -> None:
    """Update test case data in place for use by the templates."""
    generator_lib.update_test_case(case, groups)


def filter_tojson(data, separators=(',', ':'), indent=None) -> str:
    """Filter `tojson` that JSON encodes a string with flexible settings."""
    return json.dumps(data, separators=separators, indent=indent)


def filter_escape_whitespace_and_quote(data: str) -> str:
    """Escape whitespace using CARRIAGE_RETURN, TAB and NEWLINE, then quote."""
    data = f'"{data}"'
    for char, replacement in [("\n", "NEWLINE"), ("\t", "TAB"), ("\r", "CARRIAGE_RETURN")]:
        data = data.replace(char, f'" // {replacement} // "')
    while '// "" //' in data:
        data = data.replace('// "" //', "//")
    return data


def fortran_literal(x) -> str:
    """Format a Python scalar as a Fortran literal."""
    if isinstance(x, bool):
        return ".true." if x else ".false."
    if isinstance(x, str):
        return '"' + x.replace('"', '""') + '"'
    return str(x)


def filter_fortran_matrix(
    data: list[list] | list[str], type_spec: str | None = None, indent: int = 6, max_width: int = 80
) -> str:
    """Convert row-major nested lists to a Fortran column-major `reshape` expression.

    Each row may be a list of scalars or a string (one element per character).
    `type_spec` (e.g. "integer" or "character(len=1)") is emitted as an array
    constructor type spec; it is required when `data` has no elements.
    Expressions longer than `max_width` are split with `&` continuations, one
    matrix row per line, each indented by `indent` spaces, to stay within
    Fortran's 132-character line limit.
    """
    rows = len(data)
    cols = len(data[0]) if rows else 0
    row_strs = [", ".join(fortran_literal(x) for x in row) for row in data if len(row)]
    if not row_strs and not type_spec:
        raise ValueError("fortran_matrix needs a type_spec for an empty matrix")
    prefix = f"{type_spec} :: " if type_spec else ""
    suffix = f"], [{rows}, {cols}], order=[2, 1])"

    single = f"reshape([{prefix}{', '.join(row_strs)}".rstrip() + suffix
    if len(single) <= max_width:
        return single
    sep = ", &\n" + " " * indent
    return f"reshape([{prefix}&\n" + " " * indent + sep.join(row_strs) + suffix


def jinja_env(exercise: pathlib.Path) -> jinja2.Environment:
    """Return a configured Jinja env with filters added."""
    env = generator_lib.jinja_env(exercise)
    # Shell quoting
    env.filters["quote"] = fortran_literal
    # JSON formatting, default to compact form (`jq -c`).
    env.filters["tojson"] = filter_tojson
    # String escaping, ANSI-C style.
    env.filters["repr"] = repr
    env.filters["format_list"] = lambda x: shlex.quote(
        "[" + ",".join(f'"{i}"' if isinstance(i, str) else str(i) for i in x) + "]"
    )
    # Replace whitespace with chars and concatenation.
    env.filters["escape_quote_whitespace"] = filter_escape_whitespace_and_quote
    # Row-major nested lists to Fortran matrix.
    env.filters["fortran_matrix"] = filter_fortran_matrix

    return env


def bool_to_str(obj):
    """Recursively convert boolean values to strings in collections."""
    if isinstance(obj, dict):
        return {key: bool_to_str(val) for key, val in obj.items()}
    if isinstance(obj, list):
        return [bool_to_str(val) for val in obj]
    if obj is True:
        return ".true."
    if obj is False:
        return ".false."
    return obj


def generate(specs: pathlib.Path, exercise: pathlib.Path, check_only: bool) -> bool:
    """Generate and write test file for a given spec and exercise.

    Return if new content was generated.
    """
    config = json.loads((exercise / ".meta/config.json").read_text())
    timestamp = datetime.datetime.now(tz=datetime.UTC).replace(microsecond=0).isoformat()
    header = f"""! These tests are auto-generated with test data from:
! https://github.com/exercism/problem-specifications/blob/main/exercises/{exercise.name}/canonical-data.json
! File last updated on {timestamp}"""
    data = {
        "cases": generator_lib.get_cases(specs, exercise, update_test_case),
        "header": header,
        "solution": config["files"]["solution"][0],
        "name": exercise.name.replace("-", "_"),
    }

    # Render the template.
    try:
        template = jinja_env(exercise).get_template("template.j2")
        out = template.render(data).strip()
    except jinja2.exceptions.TemplateAssertionError as e:
        e.add_note(f"Error rendering template for {exercise.name}")
        raise

    # Check for changes or the lack thereof.
    test_file = exercise / config["files"]["test"][0]
    if test_file.exists():
        old_content = [i for i in test_file.read_text().strip().splitlines() if "last updated on" not in i]
        new_content = [i for i in out.splitlines() if "last updated on" not in i]
        if old_content == new_content:
            return False

    # Write the test file.
    if not check_only:
        test_file.write_text(out + "\n")
    return True


if __name__ == "__main__":
    generator_lib.generator_loop(generate)
