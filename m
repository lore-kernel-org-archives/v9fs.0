Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929846;
	b=D+LdtGW4JqIfbViNkBh2J7Igb8hRtuhGZxQ4v0gyGBcNlRliLo6EvLc8NYyD+F06SWS3
	 Y3Vab8w8DIStQ1MuRm29fT4WoETsWgds5IbId7Q3YWpBTWwZeA6ClU2ntcTKbUVKbeH3x
	 yLJCxublagpE+g3yCQK6SoXs1AQ3RdpAxoAmxwX74gAXfbROCnanIgI2yMlxGqsGmX46w
	 Ay1dzCY9o9trgT85YNbuaiqkK0kgs/FsTbbCgFQO4w0LhJizpoXQ0r8l1PCSppGxDvEcL
	 29bfoZ6QhY/IbEiuqW1spog/RWEfN/7TaehEryJ1i8lOUWpUvT5bZTrOn+S6bdToA5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pp0+EK9qT+2x97VpWV+18OgYEVa59SzBods16eP9daY=;
	b=YbIMdvB06fdEuYnPfkplnYYFBCe2FLQZ6GxoiLCVs2K5A3RJjjD+JXJsJd7LtZ9p7uee
	 xT9SCn5Sg+lg4X1olBA7udGPc0nEbZihWbDcsGCZU7led/tQyKi+f1uhYk0r75etkJgXZ
	 iyP40P7DVR8fXsqY9E1J3igxQMJfkPuLdrButDJP+YvHpnFRxr/kfYlmi40X7Kus3n0Gr
	 CrnuqvAQrHz0FPzAlaqJdiZmM+pJMITBhUxCS993sxbTvwjRL+kBcKiJGziIroYNJrE66
	 fkvDMVhFSiobTrPA6nbCmoodHNB+6lQRKFRnAtIslwO961MP+aKi/zgu33RnLL0ggDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JBeAEX3O;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72CDA606A31A
	for <v9fs@lists.linux.dev>; Tue, 22 Dec 2026 08:57:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72CDA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JBeAEX3O
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so4461925e9.0
        for <v9fs@lists.linux.dev>; Tue, 22 Dec 2026 00:57:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797929844; x=1798534644; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pp0+EK9qT+2x97VpWV+18OgYEVa59SzBods16eP9daY=;
        b=JBeAEX3OB7jFe+nZoj6rNID7biGc+z90/EYWarJqJE0fQJ5akp98tGppYgr0T2De1S
         /0WdgE0exfD3C6s2o06cIqMJoDhKD69jMQ/QNcZc10r61kaipPeaoVaKj23sJ9gJo007
         6qgqtdFd3SbrfTBXKJLHh7KMxO3sCAy8l5/k92JI9UYORKS+A/M7QheluWR+9G30mGxc
         lpkP4LS9P/ElDruPNqqUGilJ95MEvJj+UVqRi06uBOKK6BvxPxU+Eln98F76puXH/nor
         9zDUQk9n26HtYq1OhQmBwQu1ZNi8PdQWut8/HbRQFpOtw16OfOfbbF4oPo8UbRs3Gnqq
         64GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797929844; x=1798534644;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pp0+EK9qT+2x97VpWV+18OgYEVa59SzBods16eP9daY=;
        b=PlcSmwe5f+EbGgLkXZDUd8mjX5XnJ8gwhD/mIO9KVchcBmtZWh9A166eyg+K729PoP
         Ju8PF9+1m+8FvAa96tQwldcwW000ylVZsM90yVi/9QtjAzjQl3PHCbz/xC3S/Lo0IGjL
         bO7zMa6Hd/IXTcuB5Vv5P9mnhA8fSYy4f8F+ij63K3EYx40bmxdY2ewYbs88z7MbqEK0
         apJ+H7m9P9W8iJmwA0KeNkZUP5oe4g85t/zTsRZHguqjHQKvo5d5S27OBaTVR11WyHBj
         f/kRNK6hNlF8CUo1pS9kkXE9O8a5wW5AkjfdbPJ4EruvKtVOGm5lfmNMDILxlNqqRdLx
         3oTA==
X-Forwarded-Encrypted: i=1; AL+hErE3eaz1OsoNFjsGPUtLIl7+A4dL1+L3US1CQllXB+OrB9kZ/U4Io5z+vQYmFZoQ28F9S5qc@lists.linux.dev
X-Gm-Message-State: AB4q+uE8kdhOi0FtDrA2+aU3zgEjB2s92aTA75Np+rUwkdyl0OoMgBpz
	7APtzzIFE27Yw7Q5DY8a5gRyCTE1jX6iA4jxR7M34f2BZ37Wt7WDKrHo
X-Gm-Gg: AZFdTZflQIRRMIK7N+C8EaKe6WwONFwYIhGJ9qrXZuO1ej/D1bm9wX9qdMrbQZsU1aQ
	sy02BlHerG3JiwM+oRiVINqoxhZMXlqMcm1FsgWCCkeFGzek0ctWSDGFccimso8O6w9LBFfRRba
	bWpOBx5IAeesUvHTitpuxY8Lyz5XBlrWsiZAX2uvJJ/c83ZrEa2As5cIUhoe00sntBMhRh4CcqN
	MklydrOdx3wufzbRk5lXa/qQv5+6meSE44I1c0JAA5yMSSV8NcB2lWMh6lNwP8RYOGz76P8Dhzz
	l+gocBhi67yjn8sGSTFW+JReb/UD2duXpMYA7xLI20Tihs1a0C71hHnbCX+qKl6sRSjB1uj5MTl
	ttB5+S8qK+aDsBd155je0bjACZh5JjNC+KkZd5pGg5OaIozcg7w3nF4i3KnvEopNRrLt+T/cAYg
	VE85nHL3bDf3QPzgmtTIRimxPwDmxlYgzGBfvLQV+l4+IZ5a5Ft1oVnQA0iEe7bsEz5w06lMeZ/
	/AsvSAI+C+KVZFMQNS3C15CioF2ow3oW5/JLOLEV6LYMoz9PIfOCTwMW7dHaZxu1hXF7GFgdWJD
	AqQQcm7CxKLcnTSPx2NwxIcZFqXRq4qCh5R18JAZrbGpBxPrM6Jx+SA0rtUOPi3aSts/YrawoYQ
	0ChfU1tF6UFF1TFWEI4TO5MAGCZd+WAXSaw==
X-Received: by 2002:a05:600c:e41a:b0:4bd:c354:3892 with SMTP id 5b1f17b1804b1-4bdcf85bb6fmr21524885e9.2.1797929843743;
        Tue, 22 Dec 2026 00:57:23 -0800 (PST)
Received: from MacBookPro.tailc5ff58.ts.net ([2001:16a4:13:60fb:f46a:92ce:2d9a:7e74])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm209992535e9.7.2026.12.22.00.57.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 00:57:23 -0800 (PST)
From: Mohammed Alquraini <mohammed.saad.alquraini@gmail.com>
To: Eric Van Hensbergen <ericvh@kernel.org>,
	Latchesar Ionkov <lucho@ionkov.net>,
	Dominique Martinet <asmadeus@codewreck.org>
Cc: Christian Schoenebeck <linux_oss@crudebyte.com>,
	Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	v9fs@lists.linux.dev,
	xen-devel@lists.xenproject.org,
	linux-kernel@vger.kernel.org,
	Mohammed Alquraini <mohammed.saad.alquraini@gmail.com>,
	stable@kernel.org
Subject: [PATCH 1/2] 9p/xen: don't read the ring order back from the shared page
Date: Tue, 22 Dec 2026 11:57:12 +0300
Message-ID: <20261222085713.34698-1-mohammed.saad.alquraini@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: v9fs@lists.linux.dev
List-Id: <v9fs.lists.linux.dev>
List-Post: <mailto:v9fs@lists.linux.dev>
List-Help: <mailto:v9fs+help@lists.linux.dev>
List-Subscribe: <mailto:v9fs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:v9fs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:v9fs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

xen_9pfs_front_alloc_dataring() publishes the data ring order to the
backend in the shared intf page, and the frontend reads it back from
there: XEN_9PFS_RING_SIZE() uses it to size and mask the in and out
rings, and xen_9pfs_front_free() uses it to bound the grant revocation
loop and to size the free of the data pages. The intf page is granted
to the backend with write access, so a malicious or buggy backend can
change the order after the rings have been allocated.

With a larger order, p9_xen_request() can write and p9_xen_response()
can read past the end of the data pages, at offsets the backend can
choose through the ring indexes in the same page. At teardown,
xen_9pfs_front_free() can read and write past the end of the intf page,
and free_pages_exact() frees pages beyond the end of the allocation.

Keep a private copy of the order in struct xen_9pfs_dataring and use it
instead.

Fixes: 36f9967531da ("9p/xen: increase XEN_9PFS_RING_ORDER")
Cc: stable@kernel.org
Signed-off-by: Mohammed Alquraini <mohammed.saad.alquraini@gmail.com>
---
 net/9p/trans_xen.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/net/9p/trans_xen.c b/net/9p/trans_xen.c
index 690d941236b6..9c02aab53584 100644
--- a/net/9p/trans_xen.c
+++ b/net/9p/trans_xen.c
@@ -22,7 +22,7 @@
 
 #define XEN_9PFS_NUM_RINGS 2
 #define XEN_9PFS_RING_ORDER 9
-#define XEN_9PFS_RING_SIZE(ring)  XEN_FLEX_RING_SIZE(ring->intf->ring_order)
+#define XEN_9PFS_RING_SIZE(ring)  XEN_FLEX_RING_SIZE((ring)->ring_order)
 
 struct xen_9pfs_header {
 	uint32_t size;
@@ -38,6 +38,8 @@ struct xen_9pfs_dataring {
 
 	struct xen_9pfs_data_intf *intf;
 	grant_ref_t ref;
+	/* intf->ring_order is backend-writable */
+	unsigned int ring_order;
 	int evtchn;
 	int irq;
 	/* protect a ring from concurrent accesses */
@@ -299,7 +301,7 @@ static void xen_9pfs_front_free(struct xen_9pfs_front_priv *priv)
 		cancel_work_sync(&ring->work);
 
 		if (ring->data.in) {
-			for (j = 0; j < (1 << ring->intf->ring_order); j++) {
+			for (j = 0; j < (1 << ring->ring_order); j++) {
 				grant_ref_t ref;
 
 				ref = ring->intf->ref[j];
@@ -307,7 +309,7 @@ static void xen_9pfs_front_free(struct xen_9pfs_front_priv *priv)
 				ring->intf->ref[j] = INVALID_GRANT_REF;
 			}
 			free_pages_exact(ring->data.in,
-					 1UL << (ring->intf->ring_order +
+					 1UL << (ring->ring_order +
 						 XEN_PAGE_SHIFT));
 			ring->data.in = NULL;
 			ring->data.out = NULL;
@@ -380,6 +382,7 @@ static int xen_9pfs_front_alloc_dataring(struct xenbus_device *dev,
 		ring->intf->ref[i] = ret;
 	}
 	ring->intf->ring_order = order;
+	ring->ring_order = order;
 	ring->data.in = bytes;
 	ring->data.out = bytes + XEN_FLEX_RING_SIZE(order);
 
-- 
2.50.1 (Apple Git-155)

