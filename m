Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797669751;
	b=jJXUvsrJFbe6ojZzpDShcWnAQ7Mv8wnonCQ7F0+s6svy3SfnSUdhXgnMmODdQPvMkjSQ
	 eUmown54GHaxt2yu8BGvpufIE3T4Q/6D7Pn0QSWqcO5BjoJWxW1OMKZeTvBnzGs7X+ROP
	 s4K1gKQuR6wnX7rf43WzNQaNfzph+dsHwfXJkZ2nBrvQJsMH3zVghlmairscZiTgJrszt
	 6dRqKS3T5LFWsR7HHiMgxOIFadgD5tZyMgagbb5OMaSVj8Yccix2dhoIxbTZJL8nDfRa3
	 KgklGL97RuC9+1d0OPSZGuiliScs57YzZ0iHKcSfHNRMkKu7eSiTh6KBDK3zDqY6AfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797669751;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Ol74II9YVdvni3R/sV9R04s9CBm103QrfA+cF9MVePM=;
	b=obUfkYZaJaB03L4HWf3YgjmpbJMn2SovHNQ8LE2lV+SUGSGweOqAuinVmym8mXUmgDIa
	 oun+KDciId7fIvCKgq657lUykJrcwEBNQ1peJn88Id4gJ9CMVwc7zuqTDN1rpxIqDenhl
	 ZMq2uwTF4fxXPKaZFcYvIMRFo8HYIMQ85o/FI7th9G9o3st6+C/MCtz109PfC2nIfDRgC
	 yYqQWQxGfkMpXzCNS6UegmYtEkEc9LJB8uIVwvdglWvSAHBpZsy2gKJFT0FQVeLVh+GAh
	 aB2bRR5uXjegGPYAsYQcTLg+pRUKjEvsJT5DJ4DMWHTlCQjkG37xGuZrOH99F5Xm71w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=TOLaY6sK;
	arc=none smtp.remote-ip=162.62.57.64
Received: from out162-62-57-64.mail.qq.com (out162-62-57-64.mail.qq.com [162.62.57.64])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E21DE606A331
	for <v9fs@lists.linux.dev>; Sat, 19 Dec 2026 08:42:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E21DE606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=TOLaY6sK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797669739; bh=Ol74II9YVdvni3R/sV9R04s9CBm103QrfA+cF9MVePM=;
	h=From:To:Cc:Subject:Date;
	b=TOLaY6sK9xaaWxgAQaLl8TBSaMOeL1jvEAVp84drvua2VTMH/VwMrX5sCD6azkZ9n
	 s2Zxg1KeCxK1tpWGxU7JnHo/D6sVWtsoRaw6WjSyeifihmD+wGOe0rUPQDsdQRFTym
	 4RIorGT0sGG10V26NJelEkU//psaSJKJdUeubwAA=
Received: from server36.. ([2001:da8:b000:6213:78c9:c510:20bd:5ab8])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id A9128C5E; Sat, 19 Dec 2026 16:42:17 +0800
X-QQ-mid: xmsmtpt1797669737tm12epy5q
Message-ID: <tencent_82655C4717B2FBBF3E31DD784BA2E456C609@qq.com>
X-QQ-XMAILINFO: MDbayGdXPuoeurQk+2RpOXTha93mEWrhpDrdjWHouNq3tFhKe0x+XFe1Q5u7mf
	 dMXn99lRrgSBaFyCjJDV+dDx/HZNKEB9TJqp0y52nZTs0XIDDxdXyXCsUPysrKP1bXRfY9rZz7tD
	 MLd9JRN9xnBlbWN3uzJEXAjTXQsyLVZNKSpAO7WqrEVofSJXT8JdELuoM+f1ObMoAm8jvjhKwV50
	 4emjIuzZci8goAvvUL47AeTR262LBnnVFOWlpj1bigfAq+r/+UmA7i3OdUBbdArNpH46hKBmLwZi
	 GkRnPLhE389m2+2f9T8Wp0fUoTjF369JpX24P6JYLhOkyVIfJJIzJkoENG+c7e5sQCrV0Su9OS4m
	 Ks+MNRnRWDO/hKIj6bDcybPmsVb9e8gIJYDwtGX6K5uETiuJ77Sfe7mAi1ozjB09M0lrvqLs3p4a
	 H2AOZGjE91N/+tR6wvmkabedSEP9zJfnL4ERi87mKf05Mak7OXJF+6prXZvdD6dJ6tIIhCDe2Y6v
	 HCTzAeDEsQvAQqT9w4ywN+LhqSqJEXdF5puiz1NQo08PEV12isgzA+6NvLXDoM1uUWYmuHj4sVw6
	 KnEz+buTKF8qdCrXXbbNQFieU8yyzjPN+eZ0TcTnRvQmFmIWHecVHFlYKinzFHMuulAUWoF0mbVG
	 Ke3oOhnrEya96QdlYYM8FREyKwmCo5EKEBxY7Nz/eCAXj4VuyDnObPL9UAbowyFHmayL7dwyrxnj
	 Omd0fSDqSkEE7JGY32d1+z9mKlF7QVc+NGAkDkahSj8/GMz+GYVSlevF89gf9CfVZb+F/mRnZu9r
	 heLMlPREZ/BkiVBCBMWAoLLOuSPg05b1zhMQjvMv1UITrqHsB1tY+QRWTjP/3P0PhIF1/XsuqWRK
	 MrV1WtojKLd8LBl1aBlxyRkSi1kr/gFpGYVr78v8JyYAhzXQQcniat8euTuXOyjnhsLpmvPveMjh
	 ZcrMrhYJI/ihCuKbo0vxdUOSowvLf2BoSvmZSHXIiIB+fI6D25d5BXNHOGOdrsavnsKA+JdLwt9h
	 KXv1prMKqadqcmeQoFChZJNZWj2ZNsl3KDDr7Zle+0ZAOZ9aQP1yvUC4x34HRVv3L7vEfqH22Qij
	 5lthtd6BpqOgy6so1J3maSMMkWFkAh0ANMBDrR
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Syh-Xiong <1850029304@qq.com>
To: ericvh@kernel.org,
	lucho@ionkov.net,
	asmadeus@codewreck.org
Cc: linux_oss@crudebyte.com,
	v9fs@lists.linux.dev,
	Syh-Xiong <1850029304@qq.com>
Subject: [PATCH v2] net/9p/usbg: fix TOCTOU races in usb9pfs_clear_tx()
Date: Sat, 19 Dec 2026 16:42:14 +0800
X-OQ-MSGID: <20261219084214.1722771-1-1850029304@qq.com>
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
Aborting also wakes waiters on usb9pfs->send, while the completion is
reinitialized only when a new client is created so wakeups are not lost.
Finally, p9_usbg_request() rechecks that the same client is still
attached and out_req is still valid under usb9pfs->lock before queueing
RX, so a disconnected request returns an error instead of leaking its
p9_req_t and tag.

Fixes: a478958f4c11 ("net/9p/usbg: clear stale client pointer on close")

Signed-off-by: Syh-Xiong <1850029304@qq.com>
---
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
 net/9p/trans_usbg.c | 99 ++++++++++++++++++++++++++++-----------------
 1 file changed, 61 insertions(+), 38 deletions(-)

diff --git a/net/9p/trans_usbg.c b/net/9p/trans_usbg.c
index 45b0ea594211..96cfcaf2cf19 100644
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
 
@@ -297,19 +302,26 @@ static void disable_usb9pfs(struct f_usb9pfs *usb9pfs)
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
@@ -317,27 +329,34 @@ static void disable_usb9pfs(struct f_usb9pfs *usb9pfs)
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
@@ -428,11 +447,12 @@ static int p9_usbg_create(struct p9_client *client, struct fs_context *fc)
 		return -EINVAL;
 
 	client->trans = (void *)usb9pfs;
+	reinit_completion(&usb9pfs->send);
+	spin_lock_irq(&usb9pfs->lock);
 	if (!usb9pfs->in_req)
 		client->status = Disconnected;
 	else
 		client->status = Connected;
-	spin_lock_irq(&usb9pfs->lock);
 	usb9pfs->client = client;
 	spin_unlock_irq(&usb9pfs->lock);
 
@@ -448,28 +468,24 @@ static void usb9pfs_clear_tx(struct f_usb9pfs *usb9pfs)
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
+	spin_unlock_irqrestore(&usb9pfs->lock, flags);
+	if (pending)
+		complete_all(&usb9pfs->send);
 }
 
 static void p9_usbg_close(struct p9_client *client)
@@ -485,10 +501,11 @@ static void p9_usbg_close(struct p9_client *client)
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
@@ -498,14 +515,12 @@ static void p9_usbg_close(struct p9_client *client)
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
@@ -523,7 +538,15 @@ static int p9_usbg_request(struct p9_client *client, struct p9_req_t *p9_req)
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
@@ -789,12 +812,12 @@ static void usb9pfs_disable(struct usb_function *f)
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

