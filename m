Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604537;
	b=Z3UGDOHdJLVb5m1K5BTXflONcfFHkhuSPwR2kiiixoECLBJPFSC/z3+av2N6PQHL4m6D
	 RWg5YbPLJw8NO2mbZHUK8pfjix1XyV8XQRgp1/PhQq1SSrh/hEI5Dkk29oxGTdIyJmjFT
	 IPAI7NURDG2xOEWb/M7ca1WhhlyMschTT4loo5ySlsZmOrjZlyG39SQ4MoMKyWgtMTik5
	 bqJHHTTVhKDavJuhmGpuUReRsQHbSKjFVmyK6J0o8oZnC1A9uTUDQYL+Gem2pcxB41pgG
	 B5UbVhMSUbVGVAoraQrGU5dGUxvh5hDogOtRCRMX/gVgTiaeeV+syPHdOKONsCiO4aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604537;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=TrBnHS3+1jNvwSfjq3xDJF21VwU634oW90xrTYqYjJQ=;
	b=S+C5mTBbhgJN/4gaMTMl2f3yz007gVtgdT8e8r159a41LSnmZm9ygTUN4hVj4jkBzjPo
	 OKc0cMy41R1eCGmVDDIb4vIeGwajmpDkG6ZDmC9cIrxBVvrA7yoptfxCxJB2rTEhp+pa5
	 T9aFCgirGH0fTSgG1Nc0tqlk31Q4KS30yoM4TbU0rBUuO9qmq8qyLF6U/Uqs42Fz15trg
	 d/YdLhIj6lIS/w5Ez9IUGmh5/CSUBr7Y5HdA+5g2ETqnTz6cANTY+Xd8tJljZDZ8Y2/En
	 TxfAU8U6GMpu0Ba09wAIadjZfILBLAXndymr+S4thHW26L8bhDX0ShMPIWoOvLDVLdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=dR9uNEdw;
	arc=none smtp.remote-ip=162.62.57.137
Received: from out162-62-57-137.mail.qq.com (out162-62-57-137.mail.qq.com [162.62.57.137])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EB70606A32D
	for <v9fs@lists.linux.dev>; Fri, 18 Dec 2026 14:35:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EB70606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=dR9uNEdw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797604530; bh=TrBnHS3+1jNvwSfjq3xDJF21VwU634oW90xrTYqYjJQ=;
	h=From:To:Cc:Subject:Date;
	b=dR9uNEdw9vN0WsAf539vMBdJ+Bhvgcyew35I70hNVhZ/KFSqKPEQFAizYWk7POVDi
	 DlARxDL0Nh4+PB43Mv6YiSBMtscJI+WV1GbQ085t1QkHyHk3sHb13kukkUEtBT9Qvu
	 OflSGxd5p8oSKNe0bDatqWGb1I1/JQDlLOlGgErI=
Received: from server36.. ([2001:da8:b000:6213:78c9:c510:20bd:5ab8])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 8DB91C7E; Fri, 18 Dec 2026 22:35:27 +0800
X-QQ-mid: xmsmtpt1797604527tf5sq0z57
Message-ID: <tencent_97ED3E13DC524AE0E578C6355C0F16E6FB09@qq.com>
X-QQ-XMAILINFO: N5bMR0CdcU9oHHjUVZj/ELHjGh0JUqQxhsVZClWRCu5wj69zpU17w+DXGf/h6K
	 W0amPTWGxqr+hIOY9SQoQZHUA9fvHd6afwgdMmfWLMA+ve37dE17kd4ZVp1pXh3gQC//ZRaho0xf
	 Pyt98ejTc01Hh9QUanMFqtZjO9TY9U+JU8jx0dw8C9Ezv3D0wP24oS2cLmyG4zsD9VqHt1GXtajj
	 /N5s7e2KZpmJIM7IG6Av0I86KiGI4Z7ie39vvjbW5lLnb2Ak5a+AmEzq+3hU/ajgjrzyJXlFrHJt
	 eElC4UAhkIrZm/+djokufM+djDqVrJt0D7iTaoBD6mrYsRXK3dGdLieyG/1nJLE6knlSEfnNXirO
	 siCAeD0xR+Mr//uOMR6PN+JD8kAqbvu871Lcnoth+bekQpDStojUY31s87SxMO7Oq/+yY+BGRjFN
	 VVeEUEIyN6AvfaLYQ5b64TmGtuccHp9mm/maMoJvl3SDmcPPYh4wEbxrWdNMHN5fVydKufeoQVZg
	 gckppSe31DcsM2YnHWd0eFVTM0GN67aIc9M/EPNCUm5M03jYDG1WGxoH7JGDibrk9DqfvQVTGafy
	 fMoiyYjH22tGyXVhxHYwd9vkVKIHa0K/EBX4+aIMf6tZLfdxM5kJvIrFx6Gb358ijK9VgSS3uxAs
	 OmFIkwjBt41bdVO8xVPoF5dTj7xxB1N8E2x3m/rMh1JYWujpzyOncYOyq86u5aw5RhiK60Ck0o9l
	 PVU9J7ArzK8wQlKBX5lu8hBFWMfbvB9c/QrQEzth0V4nm9MxUdxTAXm1RNjSsfQxh6LKTWp0N6mx
	 P+4LHG43LnyyhFBV0VJHIl8D1s/XTdWi+auJcyMF6qSavByoXISSO9HU73q+Jrz3ByWVGz+RKh29
	 /soI8M1Ur8ro8G5PFdR8qhAsl105+SHkHmfyPsDpnDZqFnUzDfr9CzDwK9jnb86GJfv/Kg04gHYV
	 J3ndEvUNrfQr4gLn/SUOW64FwXxU+CA/p+9uGDg2WJQAp/eOwSA9kTzQJ8ZAqZXrD0dao2G9alsY
	 wdHFch/UFNjJi7XiteljDQ1StoS1UiaP8kByy28/7CxtTsuDLbQBANDTrNAL5fTW9aDXS8pbhay4
	 7hxa4FpOLbUd2gLsj/my7/BSV/Lg==
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Syh-Xiong <1850029304@qq.com>
To: ericvh@kernel.org,
	lucho@ionkov.net,
	asmadeus@codewreck.org
Cc: linux_oss@crudebyte.com,
	v9fs@lists.linux.dev,
	Syh-Xiong <1850029304@qq.com>
Subject: [PATCH] net/9p/usbg: fix TOCTOU races in usb9pfs_clear_tx()
Date: Fri, 18 Dec 2026 22:35:25 +0800
X-OQ-MSGID: <20261218143525.1086824-1-1850029304@qq.com>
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
matching usb9pfs_tx_complete()/usb9pfs_rx_complete().  Drop the unlocked
in_req context writes, bogus client re-check, and redundant unlocked
client clear, and protect in_req/out_req publication and removal with
usb9pfs->lock before freeing them.

Fixes: a478958f4c11 ("net/9p/usbg: clear stale client pointer on close")

Signed-off-by: Syh-Xiong <1850029304@qq.com>
---
 net/9p/trans_usbg.c | 68 ++++++++++++++++++++++++---------------------
 1 file changed, 37 insertions(+), 31 deletions(-)

diff --git a/net/9p/trans_usbg.c b/net/9p/trans_usbg.c
index 45b0ea594211..ed0cc927d663 100644
--- a/net/9p/trans_usbg.c
+++ b/net/9p/trans_usbg.c
@@ -96,6 +96,9 @@ static int usb9pfs_queue_tx(struct f_usb9pfs *usb9pfs, struct p9_req_t *p9_tx_re
 	struct usb_request *req = usb9pfs->in_req;
 	int ret;
 
+	if (!req)
+		return -ENODEV;
+
 	if (!(p9_tx_req->tc.size % usb9pfs->in_ep->maxpacket))
 		req->zero = 1;
 
@@ -297,19 +300,24 @@ static void disable_usb9pfs(struct f_usb9pfs *usb9pfs)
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
@@ -317,27 +325,34 @@ static void disable_usb9pfs(struct f_usb9pfs *usb9pfs)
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
@@ -428,11 +443,11 @@ static int p9_usbg_create(struct p9_client *client, struct fs_context *fc)
 		return -EINVAL;
 
 	client->trans = (void *)usb9pfs;
+	spin_lock_irq(&usb9pfs->lock);
 	if (!usb9pfs->in_req)
 		client->status = Disconnected;
 	else
 		client->status = Connected;
-	spin_lock_irq(&usb9pfs->lock);
 	usb9pfs->client = client;
 	spin_unlock_irq(&usb9pfs->lock);
 
@@ -455,21 +470,13 @@ static void usb9pfs_clear_tx(struct f_usb9pfs *usb9pfs)
 	req = usb9pfs->in_req ? usb9pfs->in_req->context : NULL;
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
 }
 
 static void p9_usbg_close(struct p9_client *client)
@@ -488,7 +495,6 @@ static void p9_usbg_close(struct p9_client *client)
 	client->status = Disconnected;
 
 	usb9pfs_clear_tx(usb9pfs);
-	usb9pfs->client = NULL;
 
 	opts = container_of(usb9pfs->function.fi,
 			    struct f_usb9pfs_opts, func_inst);
-- 
2.34.1

