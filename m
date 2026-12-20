Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.245
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774654;
	b=qbWGCITolOb3KzcI9nuSUqlaI0ZYfVAhRrYD1FzULEGET145HIASnZgcwdu1ARYCtwJr
	 j2MHxykFz/8fzUGhgjeg9DrUrGcVgCVoj4lB+m+WDyLHpNxAD3FSfn/fIsOZ/lgxvggOW
	 /33MEHMnQYW80UEIe3ftnn9gNW4D5RIgLU+3UNlalCzQ5GCfjZ1AdKEd+b58StUEILbr3
	 CWX+DYPfi3ZG6C5aMpoL395jsVOo89SY5TiSawi7Cbgy5CcQVesw/JWVLIIhJXjPyysF7
	 pkxtFwTcxOLKjvsVAXC+8KpLPQaFw0AbkuVLsjWb7ZanjXZuMNrt4MOx30Z2iwr+rzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774654;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=vEbCcbLhGgOdOyTaLe4UI/S7mMXsHsZA/MwUGiwbrnA=;
	b=FSqxZjhhXL+ZqiHcO54kAm3acOxG05nkJbjB7E3t8Jfk9SG0BTS88R0OiEdB9GF3HtEX
	 QyWbcPMN0tRC+OVffBba0UJxeRNt+hyvc5ewpmseaQWrJXoRmi5lQzTzAkYQhfwx0uXVZ
	 Q+4w8qBrqecZ9j5JQuVMJBF2aVjG7n77aieVBqvFElU5MbqT9GhvR/Ni40NIc5POiycjL
	 Ro8uD6fv2Zu4k2NBMVEmV7W6l1h4OSOfCw/mJ0XItXzX4JEzVVa6sXWYYFkmDDj1h8RRq
	 x780SYpka8anIUinhZ/xMEmyWBmIcipg3gX88sMHTGUmotCIyabS+DNioYX18YPMCCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=eUhygwVZ;
	arc=none smtp.remote-ip=203.205.221.245
Received: from out203-205-221-245.mail.qq.com (out203-205-221-245.mail.qq.com [203.205.221.245])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 830E3606A31A
	for <v9fs@lists.linux.dev>; Sun, 20 Dec 2026 13:50:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 830E3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=eUhygwVZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797774649; bh=vEbCcbLhGgOdOyTaLe4UI/S7mMXsHsZA/MwUGiwbrnA=;
	h=From:To:Cc:Subject:Date;
	b=eUhygwVZ2FmhjkzXkkq8DtApDquqJP+CGjUb8QU7s0qAaleF5sppF04tCXyduJi2c
	 pehheDPrPlLc6d4IamNZG97iHavxcAV/TPdyLTAA4LaayrYlF1tcl/rDZgCNsjJ3vB
	 Y/FwzHQGx3WIERB8Z+Tin0TJy9V1AClxBVGnVvUs=
Received: from server36.. ([2001:da8:b000:6213:ed1f:401:9e6:bf4c])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id CAEBA273; Sun, 20 Dec 2026 21:50:46 +0800
X-QQ-mid: xmsmtpt1797774646tqxu6si0y
Message-ID: <tencent_6E869CEF38A9EBDA4240BFFDA7899B4A4906@qq.com>
X-QQ-XMAILINFO: Mt+J/hTwIUE0VH07QnzLb+B6w8XUDB3rzanIkpJHmCC7d++ZC1UVlKcw6k/imS
	 OyrG7SA8VnWOWjrwIOD07MU4EB4JM5DImcpz+Mhs/FE+JEb+p0oO2SkbfGlBwbaTDJwnete3UFB2
	 FRe2oRDnIsjwlG8IDMeHLUBEB/NXM1wsX93fXPUm27oi254aqRmQ/fQZon47tI/n6syIEknIpzLJ
	 B1iSMsMK0F1Vdk5OfWeWYovpotvFXUznUXR4mZ/Dtm4ol9GCVwR7mVGP7WB9aP72FOlAeYMG/DHD
	 FKwFZPLXToGKF6HPgclM9BSTOb1I4uodWAA1sFXKP6kh6hpjy2oohfFu9IjhwvGXOzgXW58pu95k
	 vzxbyAfPOJU5rjxPxtBgdTbtMry2Oi8kBbwUAP39+PmKcRuM6E/Ly+4sFj7tmMMkKcyeQL+vHa1n
	 p0FVxFVS3Jy6wPLVIj3dD5RD0R6FVC6kQKizxvaRdpyyCeT33OmBAxTtBco/wDmqLBh7KAvzMNQs
	 4V9zUNF8IIGJZWSN+ttLV7u5ePzUtHtEZpmiAesXW4fW1nUZWVNFT9a0iau+1rppKdfsTf+OyEcX
	 MWFksTNmJFJ0W7uIWCi1tXr8A7gj3lTt++2HXSTU1AspfR9WxmoD9gYd/wjC4hRMqba3k4xffpqQ
	 XlCSLiWH8m4igm4w7P6lAKqt7VXRNm6mA0v/K+eKYjnkwIKVslfdXNQMtP4EiDSFkQtipRE3GzVY
	 rE6wccSwQ/OnqItNGWbaVcnB72XB6F3Ui9TG86mSKrhM6E0FacOeSYgYv2+Nm3IYLkgo/ACSWhfq
	 41Tj4DT2eQSwLikL7mDr+oMrKiVC8RNdUIalNADSdTiYkhKLQIfLjdntoyuu8Heb3eZ6ib8ewTx1
	 Uq+JoO2qE0aTuuYYBvMrbAZJ463Epds9GAOj+k12L88Aez0F588VQ6rqnHK6NwxSRFxv2A6uHeM9
	 No3XR0bcdf4XQPm2VqtW3EfNo18I35j3PNhUWgFuKnxgizXG4vDUDLaAahMLCyZLkPqXa/8GlbOJ
	 xK2NuF4IizoJjlC3qt/4r2+2Zpit+D0F8UiGtgFhE+n5w+LxZAZsVfKHF4rLdhOhaAH88u4Cqgke
	 o2vLOtRGLcgIGY9kZeH902OHbRUbdJHRZZ3KwaY2BYEsX8BQeQsX7V6B5YwI5tPlX4SNCZ
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Syh-Xiong <1850029304@qq.com>
To: ericvh@kernel.org,
	lucho@ionkov.net,
	asmadeus@codewreck.org
Cc: linux_oss@crudebyte.com,
	v9fs@lists.linux.dev,
	Syh-Xiong <1850029304@qq.com>
Subject: [PATCH v2] net/9p/usbg: fix TOCTOU race in usb9pfs_clear_tx()
Date: Sun, 20 Dec 2026 21:50:44 +0800
X-OQ-MSGID: <20261220135044.3354181-1-1850029304@qq.com>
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

usb9pfs_clear_tx() drops usb9pfs->lock and then keeps dereferencing
usb9pfs->in_req, re-checks usb9pfs->client, and calls p9_client_cb()
with pointers snapshotted before the unlock.

A concurrent usb9pfs_disable() or p9_usbg_close() can free in_req or the
p9_client in that window, leading to NULL dereference or use-after-free.
The unlocked client re-check is also racy and skips the completion in
the normal path.

Keep the abort path under usb9pfs->lock using the captured client and
request, read in_req->context before clearing it inside the in_req NULL
check, and remove the unlocked in_req writes and client re-check.

Fixes: a478958f4c11 ("net/9p/usbg: clear stale client pointer on close")

Signed-off-by: Syh-Xiong <1850029304@qq.com>
---
Changes in v2:
 - Fix the hunk typo that evaluated in_req->context before checking
   in_req for NULL and always assigned NULL to req. Read req from
   in_req->context before clearing it inside the if (in_req) block.
---
 net/9p/trans_usbg.c | 31 ++++++++++++++-----------------
 1 file changed, 14 insertions(+), 17 deletions(-)

diff --git a/net/9p/trans_usbg.c b/net/9p/trans_usbg.c
index 45b0ea594211..0248aa83f954 100644
--- a/net/9p/trans_usbg.c
+++ b/net/9p/trans_usbg.c
@@ -447,29 +447,26 @@ static void usb9pfs_clear_tx(struct f_usb9pfs *usb9pfs)
 {
 	struct p9_client *client;
 	struct p9_req_t *req;
+	struct usb_request *in_req;
 	unsigned long flags;
 
 	spin_lock_irqsave(&usb9pfs->lock, flags);
 	client = usb9pfs->client;
 	usb9pfs->client = NULL;
-	req = usb9pfs->in_req ? usb9pfs->in_req->context : NULL;
-	if (usb9pfs->in_req)
-		usb9pfs->in_req->context = NULL;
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
+	in_req = usb9pfs->in_req;
+	if (in_req) {
+		req = in_req->context;
+		in_req->context = NULL;
+	} else {
+		req = NULL;
+	}
 
-	p9_client_cb(client, req, REQ_STATUS_ERROR);
-	usb9pfs->in_req->context = NULL;
+	if (req && client) {
+		if (!req->t_err)
+			req->t_err = -ECONNRESET;
+		p9_client_cb(client, req, REQ_STATUS_ERROR);
+	}
+	spin_unlock_irqrestore(&usb9pfs->lock, flags);
 }
 
 static void p9_usbg_close(struct p9_client *client)
-- 
2.34.1

