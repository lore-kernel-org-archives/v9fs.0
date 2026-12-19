Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797688217;
	b=IHviwaFN5nCDtnd81MkLxehvzq9FnyRe4/trztJlTCHLvHXMHTJj7ryoc53/QNsyfJ21
	 DID+oxWW1EcVZn5osL7kQQkWFrAggroxqRK4QpivI0DtDHaLEFHE3cdCA0NUs9tJAtA5A
	 EIdf+LadMU+O5ZihFb6OUO7wEVV7WgUJCI9zP/ngbXETpTvnYtf/VGHhHfOKwXyZWkgOI
	 19GQjanFQAU46FOGwtECgqJVwk4UL7tvHmj27syAruS0IVb/QetUETprAbMcKSMU129VU
	 DAMztcHFzAue6CVeDX3hxP5Kw2d7jmojKNM6EefBqtLZz40qdRduCdX9dI915LMkZwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797688217;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=JquC63htkMVXZu7Up+UpXSdQ3MMZKTl+/qvdsyy5nM8=;
	b=5DuqkXEpn1psDIUTMJQJP3NAlB6GWSXEk9IBLVgtY1+32yokYk2HniKUm8wiTa8BlPed
	 +FFG4m+b/SIs44ZZo97KFRX950lBwF65sS9nglMPkHLccX7f9m8GAZMzktpX1HGS5UNsk
	 MwOPm6eGyn/RpmAoilJX2zBzy2TsXjH+/PfwEWIYuolAg0fpTluemdF5aJ183utF9Q4kM
	 GwSJM7xa37ouafy3jz59LUfhgtYS6Mnmy252kOdxxJqj2qzl8Aya+56hf9j7PNUSFSSMs
	 iOYDfs01js46qC+rG0NL8zVUOinlbeHFcc/Q1yUxOoZVXnup8+vzC8wpXYXNA3oPjjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b="KIMM/I1p";
	arc=none smtp.remote-ip=203.205.221.209
Received: from out203-205-221-209.mail.qq.com (out203-205-221-209.mail.qq.com [203.205.221.209])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20F50606A32F
	for <v9fs@lists.linux.dev>; Sat, 19 Dec 2026 13:50:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20F50606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=KIMM/I1p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797688205; bh=JquC63htkMVXZu7Up+UpXSdQ3MMZKTl+/qvdsyy5nM8=;
	h=From:To:Cc:Subject:Date;
	b=KIMM/I1piumMv3oOZGu9xqa0k9wgFuusDMmhV1MrDzLEWfI7a5um9nH6u0KKMArF1
	 oVxrjYIEESibhKRmjc/obYcX0nvSYQ2DXm85MN48DZ0zlqgR3uL1fF2csvbkkmNo4r
	 619ih4OYFp7cqcmD12h+LYwceFANmgJpfiNMqPts=
Received: from server36.. ([2001:da8:b000:6213:c5ec:4cee:8cab:d719])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id C821E498; Sat, 19 Dec 2026 21:50:02 +0800
X-QQ-mid: xmsmtpt1797688202t7ynny3xx
Message-ID: <tencent_80388CABD4C247FFD7279A5B7FC9909CC206@qq.com>
X-QQ-XMAILINFO: N/WmRbclY25Gc3Kg9n4OQQxoATNXHDVmZj7j0mz+dN6CtRKy/8MoPCnVha/cMX
	 WImNMMXI8vXRNzWWV+LAGZmzopSAFDnOvHypYErrEd1sRlaBNbfGJ4QRt0jhfoqesuVbr+9bpbGY
	 95fjEpe74c9Uyr8vuAqG+1qCGEZ9rL4PZvfxzOoDDD2KpCNXweDDyMd+jQrkt67c0hcl5JxUIhFZ
	 X9qjewPLktr7Wkbxk1XToEoQn15qvl/+6DAh57zMyRHq+SyT50Oujjn7GNCA8MQ+/urGg3LwZN/2
	 4PqLohGL9jzKAm73hQxKpZbAf/T9XJv8+JPHUgomKJsz6+Lpf5m4O+1di9K5BFci+ijY1m0D+LKj
	 eRF78i82hd3HDvG3H8TT6hv9dlmAIzym0dzxOdzaLGU9KYAFrGxiREe+SqvCiMicgBcvOLSSSZO8
	 OW10l1b1ygNtL2vU2dLDKDWYlRHGsj8tZ7Tv0GSmd+f8kz5Gz9Gv1LkQ/IN3aPvTSwK0rGJ8xqXV
	 0hhQ8ZhSphw08TWXQQsEnSazqnZEyh/KA8PQM8K8On8ASv+NtUIOMCkzNUujy+lu6tyescuV4WbM
	 W/nPxWN5i+Jt0KHQ1ORGFu8VODHKeQo54C88QgB9iWCLIGxIJ0/6HxawlumawnTwhNxcAzZrEjNq
	 BIBFuR0vnBVkK7n1E6FQbYBWp5FQ/yWv5VrhVJ8oiGyhlwtaTL5bsalBZAeMVtvoRQ3jjD8USuZ5
	 +Aw+xKgLpBqKtrQnJPeMhcgsSmSn79j1wiENsY5jAYsxszZ/W6yhrd9lW4NVH2b8ikkhJ0MkPnGU
	 qwmCXDXD7w4wfUQiBSw3bijcxflgtaUE8Fwx+pnJO9XCh9jzKRY4VCoMCjGIOcu33ErxD4fpNtn4
	 qFynsc9u/E/HO3hHsDjDZVU4t8Az/pFIwXdtMlb3NRWz4uO2ZEA20MMl1gTL38Yt+KzOHIL85XCG
	 ht0vXjO3JNEEN9RMxWqRUwadvHXnVxGXYAlMaRcQv/oqWGs0WfqFNehGd1AAMuUXIW52t6IP8Tyo
	 bXXv7WvzHl5fOKdFyDEwwKBJsQZmSQoVoF67AtAm01ZJNOi+2WbjEjTzXhLuvixqD5WCsYjJLRBj
	 msFC9JfxtNbkHq/iPWmwTKR1ReT63UGjpZAkz7L0ECCACDw+A=
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Syh-Xiong <1850029304@qq.com>
To: ericvh@kernel.org,
	lucho@ionkov.net,
	asmadeus@codewreck.org
Cc: linux_oss@crudebyte.com,
	v9fs@lists.linux.dev,
	Syh-Xiong <1850029304@qq.com>
Subject: [PATCH v3] net/9p/usbg: fix TOCTOU races in usb9pfs_clear_tx()
Date: Sat, 19 Dec 2026 21:50:00 +0800
X-OQ-MSGID: <20261219135000.2125804-1-1850029304@qq.com>
X-Mailer: git-send-email 2.34.1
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

usb9pfs_clear_tx() snapshots usb9pfs->client and in_req->context under
usb9pfs->lock, then drops the lock and keeps using usb9pfs->in_req,
re-checks usb9pfs->client, and calls p9_client_cb() with the captured
client/request.  Between the check and the use:
 - disable_usb9pfs() can free and clear usb9pfs->in_req, causing a NULL
   dereference or use-after-free at the unlocked context writes;
 - alloc_requests() can reallocate in_req, so the stale write clears a
   new request's context and leaks its p9_req_t reference;
 - p9_usbg_close() can destroy the captured p9_client while a concurrent
   p9_usbg_create() makes the unlocked !usb9pfs->client check pass with a
   different client, leading to a use-after-free in p9_client_cb().

Keep the snapshot and use under the same usb9pfs->lock critical section,
matching usb9pfs_tx_complete()/usb9pfs_rx_complete(), and protect
in_req/out_req publication and removal with usb9pfs->lock.

The pending TX request must only be aborted after the UDC no longer owns
in_req: in_req->buf points at p9_req_t::tc.sdata, which p9_client_cb() ->
p9_req_put() may free.  Disable both endpoints before calling
usb9pfs_clear_tx(), and free the usb_request objects afterwards.
Aborting also wakes waiters on usb9pfs->send under usb9pfs->lock, and the
completion is reinitialized under the same lock when a new client is
created.

Pass the client to usb9pfs_transmit() and reject submission with
-ESHUTDOWN when usb9pfs->client != client under usb9pfs->lock, so a
disconnect/reconfigure race cannot queue a TX request with no attached
client and leak its p9_req_t reference and tag.  p9_usbg_request() also
rechecks client/out_req under the lock before queueing RX so a
disconnected request returns an error instead of leaking the request.

Fixes: a478958f4c11 ("net/9p/usbg: clear stale client pointer on close")

Signed-off-by: Syh-Xiong <1850029304@qq.com>
---
Changes in v3:
 - Move reinit_completion(&usb9pfs->send) and complete_all() under
   usb9pfs->lock so a gadget-disable complete_all() cannot latch
   send.done = UINT_MAX on a newly mounted client.
 - Pass client to usb9pfs_transmit() and reject submission with
   -ESHUTDOWN when usb9pfs->client != client under usb9pfs->lock,
   preventing p9_req_t/tag leaks after disconnect and reconfigure.

Changes in V2:
 - Disable both endpoints before aborting the pending TX request so the
   UDC can no longer DMA into tc.sdata when p9_client_cb() drops the
   last p9_req_t reference.
 - Wake waiters on usb9pfs->send when aborting TX and reinitialize the
   completion when a new client is created, avoiding teardown hangs and
   lost wakeups.
 - Recheck that the same client is attached and out_req is valid under
   usb9pfs->lock in p9_usbg_request() before queueing RX, preventing
   request/tag leaks and out_req UAF after disconnect.
 - Move usb9pfs_clear_tx() into disable_usb9pfs() after disable_ep() and
   before freeing the usb_request objects, and set dev->inuse = false
   after teardown in p9_usbg_close().
---
 net/9p/trans_usbg.c | 107 +++++++++++++++++++++++++++-----------------
 1 file changed, 67 insertions(+), 40 deletions(-)

diff --git a/net/9p/trans_usbg.c b/net/9p/trans_usbg.c
index 45b0ea594211..d22466c773e0 100644
--- a/net/9p/trans_usbg.c
+++ b/net/9p/trans_usbg.c
@@ -89,6 +89,8 @@ struct f_usb9pfs_dev {
 static DEFINE_MUTEX(usb9pfs_lock);
 static struct list_head usbg_instance_list;
 
+static void usb9pfs_clear_tx(struct f_usb9pfs *usb9pfs);
+
 static int usb9pfs_queue_tx(struct f_usb9pfs *usb9pfs, struct p9_req_t *p9_tx_req,
 			    gfp_t gfp_flags)
 {
@@ -96,6 +98,9 @@ static int usb9pfs_queue_tx(struct f_usb9pfs *usb9pfs, struct p9_req_t *p9_tx_re
 	struct usb_request *req = usb9pfs->in_req;
 	int ret;
 
+	if (!req)
+		return -ENODEV;
+
 	if (!(p9_tx_req->tc.size % usb9pfs->in_ep->maxpacket))
 		req->zero = 1;
 
@@ -128,12 +133,16 @@ static int usb9pfs_queue_rx(struct f_usb9pfs *usb9pfs, struct usb_request *req,
 	return ret;
 }
 
-static int usb9pfs_transmit(struct f_usb9pfs *usb9pfs, struct p9_req_t *p9_req)
+static int usb9pfs_transmit(struct f_usb9pfs *usb9pfs,
+	 struct p9_client *client, struct p9_req_t *p9_req)
 {
 	int ret = 0;
 
 	guard(spinlock_irqsave)(&usb9pfs->lock);
 
+	if (usb9pfs->client != client)
+		return -ESHUTDOWN;
+
 	ret = usb9pfs_queue_tx(usb9pfs, p9_req, GFP_ATOMIC);
 	if (ret)
 		return ret;
@@ -297,19 +306,26 @@ static void disable_usb9pfs(struct f_usb9pfs *usb9pfs)
 {
 	struct usb_composite_dev *cdev =
 		usb9pfs->function.config->cdev;
+	struct usb_request *in_req, *out_req;
+	unsigned long flags;
 
 	disable_ep(cdev, usb9pfs->in_ep);
 	disable_ep(cdev, usb9pfs->out_ep);
 
-	if (usb9pfs->in_req) {
-		usb_ep_free_request(usb9pfs->in_ep, usb9pfs->in_req);
-		usb9pfs->in_req = NULL;
-	}
+	usb9pfs_clear_tx(usb9pfs);
+
+	spin_lock_irqsave(&usb9pfs->lock, flags);
+	in_req = usb9pfs->in_req;
+	out_req = usb9pfs->out_req;
+	usb9pfs->in_req = NULL;
+	usb9pfs->out_req = NULL;
+	spin_unlock_irqrestore(&usb9pfs->lock, flags);
+
+	if (in_req)
+		usb_ep_free_request(usb9pfs->in_ep, in_req);
+	if (out_req)
+		free_ep_req(usb9pfs->out_ep, out_req);
 
-	if (usb9pfs->out_req) {
-		free_ep_req(usb9pfs->out_ep, usb9pfs->out_req);
-		usb9pfs->out_req = NULL;
-	}
 	dev_dbg(&cdev->gadget->dev, "%s disabled\n",
 		usb9pfs->function.name);
 }
@@ -317,27 +333,34 @@ static void disable_usb9pfs(struct f_usb9pfs *usb9pfs)
 static int alloc_requests(struct usb_composite_dev *cdev,
 			  struct f_usb9pfs *usb9pfs)
 {
+	struct usb_request *in_req, *out_req;
+	unsigned long flags;
 	int ret;
 
-	usb9pfs->in_req = usb_ep_alloc_request(usb9pfs->in_ep, GFP_ATOMIC);
-	if (!usb9pfs->in_req) {
+	in_req = usb_ep_alloc_request(usb9pfs->in_ep, GFP_ATOMIC);
+	if (!in_req) {
 		ret = -ENOENT;
 		goto fail;
 	}
 
-	usb9pfs->out_req = alloc_ep_req(usb9pfs->out_ep, usb9pfs->buflen);
-	if (!usb9pfs->out_req) {
+	out_req = alloc_ep_req(usb9pfs->out_ep, usb9pfs->buflen);
+	if (!out_req) {
 		ret = -ENOENT;
 		goto fail_in;
 	}
 
-	usb9pfs->in_req->complete = usb9pfs_tx_complete;
-	usb9pfs->out_req->complete = usb9pfs_rx_complete;
+	in_req->complete = usb9pfs_tx_complete;
+	out_req->complete = usb9pfs_rx_complete;
+
+	spin_lock_irqsave(&usb9pfs->lock, flags);
+	usb9pfs->in_req = in_req;
+	usb9pfs->out_req = out_req;
+	spin_unlock_irqrestore(&usb9pfs->lock, flags);
 
 	return 0;
 
 fail_in:
-	usb_ep_free_request(usb9pfs->in_ep, usb9pfs->in_req);
+	usb_ep_free_request(usb9pfs->in_ep, in_req);
 fail:
 	return ret;
 }
@@ -428,11 +451,12 @@ static int p9_usbg_create(struct p9_client *client, struct fs_context *fc)
 		return -EINVAL;
 
 	client->trans = (void *)usb9pfs;
+	spin_lock_irq(&usb9pfs->lock);
+	reinit_completion(&usb9pfs->send);
 	if (!usb9pfs->in_req)
 		client->status = Disconnected;
 	else
 		client->status = Connected;
-	spin_lock_irq(&usb9pfs->lock);
 	usb9pfs->client = client;
 	spin_unlock_irq(&usb9pfs->lock);
 
@@ -448,28 +472,24 @@ static void usb9pfs_clear_tx(struct f_usb9pfs *usb9pfs)
 	struct p9_client *client;
 	struct p9_req_t *req;
 	unsigned long flags;
+	bool pending;
 
 	spin_lock_irqsave(&usb9pfs->lock, flags);
 	client = usb9pfs->client;
 	usb9pfs->client = NULL;
 	req = usb9pfs->in_req ? usb9pfs->in_req->context : NULL;
+	pending = !!req;
 	if (usb9pfs->in_req)
 		usb9pfs->in_req->context = NULL;
-	spin_unlock_irqrestore(&usb9pfs->lock, flags);
-
-	if (!req || !client)
-		return;
-
-	usb9pfs->in_req->context = NULL;
-
-	if (!usb9pfs->client)
-		return;
-
-	if (!req->t_err)
-		req->t_err = -ECONNRESET;
+	if (req && client) {
+		if (!req->t_err)
+			req->t_err = -ECONNRESET;
+		p9_client_cb(client, req, REQ_STATUS_ERROR);
+	}
 
-	p9_client_cb(client, req, REQ_STATUS_ERROR);
-	usb9pfs->in_req->context = NULL;
+	if (pending)
+		complete_all(&usb9pfs->send);
+	spin_unlock_irqrestore(&usb9pfs->lock, flags);
 }
 
 static void p9_usbg_close(struct p9_client *client)
@@ -485,10 +505,11 @@ static void p9_usbg_close(struct p9_client *client)
 	if (!usb9pfs)
 		return;
 
+	spin_lock_irq(&usb9pfs->lock);
 	client->status = Disconnected;
+	spin_unlock_irq(&usb9pfs->lock);
 
-	usb9pfs_clear_tx(usb9pfs);
-	usb9pfs->client = NULL;
+	disable_usb9pfs(usb9pfs);
 
 	opts = container_of(usb9pfs->function.fi,
 			    struct f_usb9pfs_opts, func_inst);
@@ -498,14 +519,12 @@ static void p9_usbg_close(struct p9_client *client)
 	mutex_lock(&usb9pfs_lock);
 	dev->inuse = false;
 	mutex_unlock(&usb9pfs_lock);
-
-	disable_usb9pfs(usb9pfs);
-	reinit_completion(&usb9pfs->send);
 }
 
 static int p9_usbg_request(struct p9_client *client, struct p9_req_t *p9_req)
 {
 	struct f_usb9pfs *usb9pfs = client->trans;
+	unsigned long flags;
 	int ret;
 
 	if (client->status != Connected)
@@ -515,7 +534,7 @@ static int p9_usbg_request(struct p9_client *client, struct p9_req_t *p9_req)
 	if (ret)
 		return ret;
 
-	ret = usb9pfs_transmit(usb9pfs, p9_req);
+	ret = usb9pfs_transmit(usb9pfs, client, p9_req);
 	if (ret)
 		return ret;
 
@@ -523,7 +542,15 @@ static int p9_usbg_request(struct p9_client *client, struct p9_req_t *p9_req)
 	if (ret)
 		return ret;
 
-	return usb9pfs_queue_rx(usb9pfs, usb9pfs->out_req, GFP_ATOMIC);
+	spin_lock_irqsave(&usb9pfs->lock, flags);
+	if (usb9pfs->client != client || !usb9pfs->out_req) {
+		spin_unlock_irqrestore(&usb9pfs->lock, flags);
+		return -ESHUTDOWN;
+	}
+	ret = usb9pfs_queue_rx(usb9pfs, usb9pfs->out_req, GFP_ATOMIC);
+	spin_unlock_irqrestore(&usb9pfs->lock, flags);
+
+	return ret;
 }
 
 static int p9_usbg_cancel(struct p9_client *client, struct p9_req_t *req)
@@ -789,12 +816,12 @@ static void usb9pfs_disable(struct usb_function *f)
 	if (usb9pfs->client)
 		usb9pfs->client->status = Disconnected;
 	spin_unlock_irqrestore(&usb9pfs->lock, flags);
-	usb9pfs_clear_tx(usb9pfs);
 
 	if (usb9pfs->in_ep->enabled)
 		disable_usb9pfs(usb9pfs);
 
-	reinit_completion(&usb9pfs->send);
+	else
+		usb9pfs_clear_tx(usb9pfs);
 }
 
 static struct usb_function *usb9pfs_alloc(struct usb_function_instance *fi)
-- 
2.34.1

