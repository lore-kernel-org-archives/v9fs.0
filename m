Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698394;
	b=xtGSJHpokeVlSoeZ+lTFica9U3yM4irvRNkUNhoVTAYOEYpue9j7GrVKFuVdqZuLeuS0
	 xApshLRCwLuGXgTSUu01Ck/sWr4nqSpGQl/mV/MI99c7XXtSmGs/MrIwAGbsb7Oy3Qe8P
	 JIYs45NzkDgLG6+KWV7pV7Q93N1Mb+jT4Ki5RQDcgGUmstgImdyOSlMK6qMYUCTX4951x
	 aDlX2ue3kJ2o08QCYh4zkPdFlFT6jU+Wma55fdtpSvq4iQ+J0XXADsodNVYZTCwKQdoF4
	 wiJgXsdq95murcDS4PKT2ht4z9pLHcesyfgfFMeRNIAGX07fK0RIHT7XHDa+hg1Tdww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=laygipWft+fdehC09s3bBJqcfGOPw0hw7GRxcbjGiz8=;
	b=mYgKFaQvCRXFdbhAXsTBUAh5WvnYLCFKWTr2wW9itu1S7in0RFBIwsYOJm1tnNS3XDPE
	 w8P96+/EjwBC/nG9qTzrdLH94DYJU2x+Li0OjsJAJLkBD91Zge7Puiw0p67cxlOqpz8jw
	 cp+EQzE/QY09b7ADtCMyVcMN+wpHUhlFQWx60oBQHh8K21UuvtP8LApbBJvF0ufoN/5u6
	 6A6iL/AUaAwBd91qJAwpxHSWJkduUCyz2VEygA4WAen9hBa+DAEPoRragYoKxJGde4J3J
	 /yJavdDd08nbW2etODX4u1UBECQwFoBoSFTmCgJNjspojvtYiGMYFK+XiQeQWHrBOIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0nIHFMo5;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2527C606A332
	for <v9fs@lists.linux.dev>; Sat, 19 Dec 2026 16:39:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2527C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0nIHFMo5
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f045b921caso16724665ad.3
        for <v9fs@lists.linux.dev>; Sat, 19 Dec 2026 08:39:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797698393; x=1798303193; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=laygipWft+fdehC09s3bBJqcfGOPw0hw7GRxcbjGiz8=;
        b=0nIHFMo5as/TpBQI/uVNqbmebtOn6cVd11RU27nIiwqnBUIa5MsehosOfO2MSceePu
         3A1gC05xgGFyyLK6PwpjHpCf7PR8NNFvvxEfqecjQwZtDwYiuSmHoh7RbbxMJ4GkgX4Z
         f51nJ1WPnO30zAFOPIv2sCPhCensrd861+T234MNWZS9DVqPkzZm9Mv8S+R78P5CgHbm
         lVNfRj3+rMX+lEqfCOKU+zPVxD8g+ewEYvLm5TQFf79lmcr6yvfdLVdJwUQDtY8NEaOu
         5loBrWZCDFCSp8iyILRcFQ9gN2F/PNeoQ3cwrTpVuFSRV2nlHc39kS7kPhecwnjDBjJ7
         ue5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797698393; x=1798303193;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=laygipWft+fdehC09s3bBJqcfGOPw0hw7GRxcbjGiz8=;
        b=tjcJzRcUa0DIbo6YuJPxwuexcKAUIY/fOW0qIPvYDO2OW7BSaiugb8mrkHk4p5hmSI
         4G8fSbCk3KtXdHnjZn6zWLfnYobcLhKKl+2If7hesxj/q41jeczE0Jzjr7A9RZwKUVQF
         3I5kFX6DmOODriQMrDJqvTUmVqt7dJ+HmKk6ASiLPb3W0l7zESHZI9hMVJPFs2eFZImb
         74i+vpppwvpKWePEZs8KXDlGDk5YtSJCCW4SvvoJVhBg1utf0iE8/tIrg8juUu4EsKgk
         Dir20jZZAG3jiPq1p3oTWzariRAwlYyE70iFZSPYL9aSXFn6Rcug4xEMFT46Jt0kHmU4
         yBFw==
X-Forwarded-Encrypted: i=1; AL+hErHe7gE4f8kKvzqaCtRRaU/ZH7D/7kxxaRPWi94Rtym3uPoxBJyBfBfQgWbc8yRtne8owheQ@lists.linux.dev
X-Gm-Message-State: AB4q+uHlKYG5EOOCfwMiYLqtdHJKDmCJrJcCE5Sn9RyAfN/EL56rp4q0
	GcseXtv3dEYex6TwgpGVQYQ7uzvwtgk8jzFeUVzokVaMOE5gYfiddn+i
X-Gm-Gg: AZFdTZc6Vrf4D/d3wQ9JZT5cLojzA9iQhSGVeQGMckRQKwpQ8DXUZF57FScMNIMhtU8
	wIV9ze9N0qX7Vf4qSFfIl29MtPQxS7ySh9WQpeHwr8R9CuqpPYcJFELQh3DHeae+wj/JqKTZN2g
	1BY933gqokVd5e2fGrwxOFPvV6tfrbP3R9ZYzp4eVE8dwcVluvaSGD0uho2aBkyRzvjkirYi/2/
	4jwNfrMTrdxcHFc27g93aLLWH430PUWm3BvKDZw/6MY3o5X8uZRXTS5UN7bl6M80+O6bLFSIUVq
	+NYSE0Nh9M6WKbnxsIHpgaXar6fnn33KUAZNHEzN1SdP33gEFgKDbq0gAEDLNe3aZOH1hoA0IA5
	LzALw9MokWp0BQ7rJuBIbpmawjnGpjfRkvLg7leE6g9qO5JE0uopNtGq0yA0rdrSgHj+MFoJkfD
	4T+xTEPanf3MVsRLZYh9FGY8JekcV8MfvBV8XX2TaSdCQhB3u8qShPZFPYywANwd0Tiwl/agECs
	Hwp3/xLLBokqG76ypEZI547m+UK88FpM1U8CBshrgiIQW17u5ZvsBrpXOW0Yatb6IKvMwhrp/FY
	y2PZsOvfYyS/9UB7GE+MZijSP4RXO6yI1wC/mTmR+6ETfQHFJtJ+5pWL65kBlVHEFVSjYYGZ1/8
	=
X-Received: by 2002:a17:902:ecd2:b0:2ef:f3fc:e610 with SMTP id d9443c01a7336-2f58cce0917mr19097695ad.57.1797698393261;
        Sat, 19 Dec 2026 08:39:53 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51bf4dsm13576595ad.66.2026.12.19.08.39.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:39:53 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Eric Van Hensbergen <ericvh@kernel.org>,
	Latchesar Ionkov <lucho@ionkov.net>,
	Dominique Martinet <asmadeus@codewreck.org>
Cc: Christian Schoenebeck <linux_oss@crudebyte.com>,
	v9fs@lists.linux.dev,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH 2/2] 9p/rdma: return -ERESTARTSYS when semaphore wait is interrupted
Date: Sun, 20 Dec 2026 00:39:45 +0800
Message-ID: <f28e6e6682a56f0b346503db1e5e22effece7df2.1797697004.git.zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <cover.1797697004.git.zong.carry@gmail.com>
References: <cover.1797697004.git.zong.carry@gmail.com>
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

When down_interruptible() on rdma->rq_sem or rdma->sq_sem in
rdma_request() is interrupted by a signal, the RDMA transport returns
-EINTR and intentionally leaves the RDMA connection open (checking
err != -EINTR at recv_error).  However, p9_client_rpc() in
net/9p/client.c treats only -ERESTARTSYS and -EFAULT as benign
transport errors and sets client->status = Disconnected for any other
error code, including -EINTR.  Because trans_rdma has no reconnect
path, a single signal arriving while a caller waits for a receive or
send queue slot leaves the mount disconnected, and every subsequent
request fails with -EIO.

Return -ERESTARTSYS from both down_interruptible() waits in
rdma_request() and update the recv_error guard to check
err != -ERESTARTSYS, matching the generic client layer's convention.

Tested against a Soft-RoCE reproducer on v7.4-rc5+ (d14d00a5fea1) with
32 in-flight requests and 8 threads interrupted by SIGINT while waiting
on rq_sem: before the fix, the remaining 32 requests and all later
stat() calls failed with -EIO; after the fix, the 8 signalled threads
return -EINTR while the other 32 and subsequent stat() calls succeed.
Compile-tested on 9p-next (45cf2b26cf26) with KASAN and -Werror.

Fixes: 2f52d07cb75d ("9P/RDMA: Improve error handling in rdma_request")
Fixes: 8b894adb2b7e ("9p/rdma: do not disconnect on down_interruptible EAGAIN")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 net/9p/trans_rdma.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/net/9p/trans_rdma.c b/net/9p/trans_rdma.c
index c60a2bb1d3a3..e28e6a531516 100644
--- a/net/9p/trans_rdma.c
+++ b/net/9p/trans_rdma.c
@@ -365,7 +365,7 @@ static int rdma_request(struct p9_client *client, struct p9_req_t *req)
 	 * overflowing the RQ.
 	 */
 	if (down_interruptible(&rdma->rq_sem)) {
-		err = -EINTR;
+		err = -ERESTARTSYS;
 		goto recv_error;
 	}
 
@@ -408,7 +408,7 @@ static int rdma_request(struct p9_client *client, struct p9_req_t *req)
 	wr.num_sge = 1;
 
 	if (down_interruptible(&rdma->sq_sem)) {
-		err = -EINTR;
+		err = -ERESTARTSYS;
 		goto dma_unmap;
 	}
 
@@ -443,7 +443,7 @@ static int rdma_request(struct p9_client *client, struct p9_req_t *req)
  recv_error:
 	kfree(rpl_context);
 	spin_lock_irqsave(&rdma->req_lock, flags);
-	if (err != -EINTR && rdma->state < P9_RDMA_CLOSING) {
+	if (err != -ERESTARTSYS && rdma->state < P9_RDMA_CLOSING) {
 		rdma->state = P9_RDMA_CLOSING;
 		spin_unlock_irqrestore(&rdma->req_lock, flags);
 		rdma_disconnect(rdma->cm_id);
-- 
2.49.0

