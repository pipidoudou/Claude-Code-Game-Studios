#!/usr/bin/env node

const DEFAULT_UPSTREAM = process.env.UNITY_MCP_HTTP_URL || "http://127.0.0.1:24302";

let sessionId = null;
let inputBuffer = Buffer.alloc(0);
let stdinClosed = false;

function log(message) {
  process.stderr.write(`[unity-mcp-http-bridge] ${message}\n`);
}

function writeFrame(message) {
  const payload = Buffer.from(JSON.stringify(message), "utf8");
  const header = Buffer.from(`Content-Length: ${payload.length}\r\n\r\n`, "ascii");
  process.stdout.write(Buffer.concat([header, payload]));
}

function parseFrames() {
  while (true) {
    const headerEnd = inputBuffer.indexOf("\r\n\r\n");
    if (headerEnd === -1) {
      return;
    }

    const headerText = inputBuffer.slice(0, headerEnd).toString("ascii");
    const headers = {};
    for (const line of headerText.split("\r\n")) {
      const separator = line.indexOf(":");
      if (separator === -1) {
        continue;
      }
      const key = line.slice(0, separator).trim().toLowerCase();
      const value = line.slice(separator + 1).trim();
      headers[key] = value;
    }

    const contentLength = Number(headers["content-length"]);
    if (!Number.isFinite(contentLength) || contentLength < 0) {
      throw new Error(`Invalid Content-Length header: ${headers["content-length"]}`);
    }

    const frameEnd = headerEnd + 4 + contentLength;
    if (inputBuffer.length < frameEnd) {
      return;
    }

    const body = inputBuffer.slice(headerEnd + 4, frameEnd).toString("utf8");
    inputBuffer = inputBuffer.slice(frameEnd);
    handleClientMessage(body).catch((error) => {
      log(`request failed: ${error.stack || error.message}`);
      process.exitCode = 1;
    });
  }
}

function parseSsePayload(rawText) {
  const messages = [];
  const chunks = rawText.split(/\r?\n\r?\n/);

  for (const chunk of chunks) {
    if (!chunk.trim()) {
      continue;
    }

    const dataLines = [];
    for (const line of chunk.split(/\r?\n/)) {
      if (line.startsWith("data:")) {
        dataLines.push(line.slice(5).trimStart());
      }
    }

    if (dataLines.length === 0) {
      continue;
    }

    const joined = dataLines.join("\n").trim();
    if (!joined) {
      continue;
    }

    messages.push(JSON.parse(joined));
  }

  return messages;
}

async function postToUpstream(message) {
  const headers = {
    "Content-Type": "application/json",
    Accept: "text/event-stream, application/json",
  };

  if (sessionId) {
    headers["Mcp-Session-Id"] = sessionId;
  }

  const response = await fetch(DEFAULT_UPSTREAM, {
    method: "POST",
    headers,
    body: JSON.stringify(message),
  });

  const nextSessionId = response.headers.get("mcp-session-id");
  if (nextSessionId) {
    sessionId = nextSessionId;
  }

  const responseText = await response.text();
  const contentType = response.headers.get("content-type") || "";

  if (!response.ok) {
    throw new Error(`upstream ${response.status} ${response.statusText}: ${responseText}`);
  }

  if (!responseText.trim()) {
    return [];
  }

  if (contentType.includes("text/event-stream")) {
    return parseSsePayload(responseText);
  }

  return [JSON.parse(responseText)];
}

async function handleClientMessage(body) {
  const parsed = JSON.parse(body);
  const responses = await postToUpstream(parsed);

  for (const response of responses) {
    writeFrame(response);
  }
}

process.stdin.on("data", (chunk) => {
  inputBuffer = Buffer.concat([inputBuffer, chunk]);
  try {
    parseFrames();
  } catch (error) {
    log(`parse failure: ${error.stack || error.message}`);
    process.exit(1);
  }
});

process.stdin.on("end", () => {
  stdinClosed = true;
  if (inputBuffer.length === 0) {
    process.exit(0);
  }
});

process.stdin.on("error", (error) => {
  log(`stdin error: ${error.stack || error.message}`);
  process.exit(1);
});

process.on("uncaughtException", (error) => {
  log(`uncaught exception: ${error.stack || error.message}`);
  process.exit(1);
});

process.on("unhandledRejection", (error) => {
  log(`unhandled rejection: ${error && error.stack ? error.stack : error}`);
  process.exit(1);
});

log(`ready; upstream=${DEFAULT_UPSTREAM}`);

if (stdinClosed) {
  process.exit(0);
}
