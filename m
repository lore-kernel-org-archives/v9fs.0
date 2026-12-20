Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.190
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797772358;
	b=TB1i0kr9fwWKvYeNhy92BInozVsuFI2cAygHmyoe4NqqR31dR5wUxIDDpig9zi3C+t4E
	 k198Bo5ASfa3aGdvYXFeD9/m23RcZzDLj56uefbzfuP3P0HbONvoFcvJpTv9joT9KOvEF
	 LA4zi9fhwfLpaMt1GPDvIoNytahzUytbI1IRFNOnzAiftELD47xvOAc9pKXP6oUpKh5Wm
	 5aLhKIw77xtPDtgIXVAUwFVmyBpREKHVuyNAxiCAgu9F7v70JZ/jNZ52AMZnQozElwNPa
	 KmoV/QyaL1iExOQYM5oF91/uZwAu8ZWkQAPceH7WsK8w7SLJLLaEl8GF7uT/sDtyLBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797772358;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=uQGlcGvPxpGL3/X4bG2s27Lg8ywiPYyOqYK2tDDjBt4=;
	b=rZwCJ74dm5/HVjMvbgeB11ppYVGOmyKROL1cL0by9WYwW3/zFwXVnaI7o1OzEGMeopmx
	 W0cASh+qa/utrIT5uvJx3KfPfxhAYfhXhqbpiKYmpi0XNJwcAPDfPDPGj3EkEiGi6R7mH
	 Uabg+A5q9HcYyZrEUZqKiyiTQ6JHeYk36ZMsZacQboHd0Fr1q+EFbE6pdzmSmR+YI9izH
	 kHWG7amjcCgGfg8UOTb5cZ2XD3/CpU4Bs3GNjWLl5Ahf1q6XQChSIAgLYgvMhr/n0ecKg
	 FfFs+WhurTqebOYSHODPmoxylq0ZBWpevZtzKi06SU8TI2Z60+G7ztnHIkYrGJ7z76Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=V4a9bu5u;
	arc=none smtp.remote-ip=203.205.221.190
Received: from out203-205-221-190.mail.qq.com (out203-205-221-190.mail.qq.com [203.205.221.190])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A7AF606A31A
	for <v9fs@lists.linux.dev>; Sun, 20 Dec 2026 13:12:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A7AF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=V4a9bu5u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797772347; bh=uQGlcGvPxpGL3/X4bG2s27Lg8ywiPYyOqYK2tDDjBt4=;
	h=From:To:Cc:Subject:Date;
	b=V4a9bu5ukJCWVQgQKErvhUHuNt7+nE0M2YeYy2i0AnolZEsYyIZ09splwdPQyDZVa
	 yvWx5cKZ8hoGYuV/iiNtBGfmsij+rRYYz9eLOa+R8xFs1TKg/NumsRVkMKkH+W4SBQ
	 fC+BWV+2sNgeqOGyZSiH0V011ysYK/QjhHWFbrsA=
Received: from server36.. ([2001:da8:b000:6213:ed1f:401:9e6:bf4c])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id 31908884; Sun, 20 Dec 2026 21:12:25 +0800
X-QQ-mid: xmsmtpt1797772345teb7agw66
Message-ID: <tencent_F6F7677C9ABAE99780CAE98DFFBB722CD80A@qq.com>
X-QQ-XMAILINFO: MVrhzCz4YLrfabfHWhhzoFn5pj7onJcuDP4MJUYFgg549vhu1ZDJwVljHeT3UU
	 vAkppi9+u//gqHvS3i7RXTJa/VB7aEyzcmdq8v3Xsq4ZkACek2H0a6WZ5QoNjy34/3FRToWzfuY+
	 42xp6YNzyZqj/4ZF66UIUIiw+JDAWksXcj38rNrl2RNAN4odkbUmnks6z+SUCdtqstfA/VRfK1mG
	 KH3htBhZxju5BDdiBk9guub62knOAO5ppCeadevaYKFxXQhRmkPCxEv1/2n0TuQ3u2Gy1CVmq7Ik
	 wNdvfvN+GjcEi4LrAibGswdPo9CNE99qNHRh8h3+tRzQ58PY3uxXeTaxjvhJQtOFR8ErPlxvY5Oa
	 jbBLjyam70Sd4AO9c9JUyKHt+MegFPsVzKtOEDYS7dvEsSrzf2/m6ZKYJcDt1l/NIJq4TwaAnkg8
	 81HoT+9623ZGZXAD37q/lgq2eyPRLmSWK6sJ/33dEjbFOHXAzR76JOMMNphkaD1abfXbMqcw/1P5
	 a6qo4z/ac8wxozfgDnUhKJICuVU4lIs269fR+dM/K6J9Wzi7l4IuEBBL5IJTbQsgdhAHQ/XsxOsm
	 Fdg9/fErm3sYXvz6whPvBdZKTMiyn5MJjO4RS94+2Q5DTr0MQ4H38v+OFOdegu9JVBTR2gWkpcqP
	 XYoGjZcVW0B3D9sbtqnnUwvazZhPOLN7kmr9yOExtscgyY9FBJstxEFe1jqgnMlTwyf8Zi0IAf30
	 +xO+GMeruLu1MVTrmEAXckd23H3YZdg6AmwVHDMgKVpQBZ02elKpwdr6QZGK8JtZ1YZQjEuyAv7U
	 Jq59c+kNrnWWFKL2nXW72VHazAvccehXmXfY8FlOM63Y3h4ddkdF87hIJtq+/OgrRuMBZRYlkgCJ
	 50dlZnfGAe6LsWLiYb2SRZ2V0AhpaeUErypNTHIlhmkGtInL5A1LNaxQxgePZaDMCck0hpc+UAg/
	 OgpTLC+NZ0AcnUAwMKYXXWvcgzU4k29it5bZOlStZrt8qJU9nFsopP/Q+6WnFlXZbGf6oi8MjzmQ
	 5XNKgP+VTj7UD8CdeLSqfDrBxhnqFQ4HMIi0GCTOjCv274vHENsKkYsKCfa52jzSmVIpxeFTMcOJ
	 7suyjQ
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Syh-Xiong <1850029304@qq.com>
To: ericvh@kernel.org,
	lucho@ionkov.net,
	asmadeus@codewreck.org
Cc: linux_oss@crudebyte.com,
	v9fs@lists.linux.dev,
	Syh-Xiong <1850029304@qq.com>
Subject: [PATCH] net/9p/usbg: fix TOCTOU race in usb9pfs_clear_tx()
Date: Sun, 20 Dec 2026 21:12:22 +0800
X-OQ-MSGID: <20261220131222.3335841-1-1850029304@qq.com>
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

Keep the abort path under usb9pfs->lock using the captured pointers, and
remove the unlocked in_req writes and client re-check.

Fixes: a478958f4c11 ("net/9p/usbg: clear stale client pointer on close")

Signed-off-by: Syh-Xiong <1850029304@qq.com>
---
 net/9p/trans_usbg.c | 27 ++++++++++-----------------
 1 file changed, 10 insertions(+), 17 deletions(-)

diff --git a/net/9p/trans_usbg.c b/net/9p/trans_usbg.c
index 45b0ea594211..e7815481f140 100644
--- a/net/9p/trans_usbg.c
+++ b/net/9p/trans_usbg.c
@@ -447,29 +447,22 @@ static void usb9pfs_clear_tx(struct f_usb9pfs *usb9pfs)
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
+	in_req = usb9pfs->in_req;
+	req = in_req->context = NULL;
+	if (in_req)
+		in_req->context = NULL;
+	if (req && client) {
+		if (!req->t_err)
+			req->t_err = -ECONNRESET;
+		p9_client_cb(client, req, REQ_STATUS_ERROR);
+	}
 	spin_unlock_irqrestore(&usb9pfs->lock, flags);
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
-
-	p9_client_cb(client, req, REQ_STATUS_ERROR);
-	usb9pfs->in_req->context = NULL;
 }
 
 static void p9_usbg_close(struct p9_client *client)
-- 
2.34.1

