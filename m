Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929861;
	b=bRNEf7lxzpUs70yqGdHfC/1IhupMAaapzmffygsoHRds9DzR7P8QVwxdajSXph07Zco7
	 yN1+XSnedbHCTygVlxlXS4hfmSM9Zi7Fcj2jCaPsDiCLRuNBs/1caYr8dyZ1V/wEld5Ol
	 tOUn4QeJopOSIbkn8ab7IAmz37lYHQgw843+poRGXCgrZhCatVHrtNxLXQvQgYFPpgHQv
	 YQXa+kKzWMlNbN3INzujoD5yFiQIIslRMKzK85+JHHr85NfX4PviuiduxBGbRhagG+p7/
	 EPNCbqNdBrgGFiqoOKdFPSoCQsZrb185n47g1cBT3hjC3UWb19FN3AnlGjUpAHBqadA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d7vTMXl5+RLH4m3Rxb3PHxnol5HQ/ud0VSGa7ufFkxY=;
	b=1UNyb0milj7E0fNOhycfVoT6mAfXzWnsNs/Krab+s5AkCDvbPxl6o58QAxkvAzubt4qJ
	 HYQ7ajhdFVzI0bHTEg2M52PjYeLfKOpzzrSuun4zE3cfwMjLECcruKQ93kV1NGYNT6Z5J
	 ov7zjqqDlFuwkBdjVpnZ/ru7/EcCrISrAx3qaYYd/vhf1yYmE5fNE6bZcFakr1cd8T1iz
	 SjOl/lRku9c/vhw3pmHtMwAo0eBKoiN9FUODpqBNIwz1Pagj+rGpbdAh6LgDWgg+piSLb
	 p36K/UNxc0rrMojIC28dAaQEj2x1CjcKyd3u4Cr9JmumyVQUIzZ6t74L1aVARUN1Lsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GcCJu0zI;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03DDF606A334
	for <v9fs@lists.linux.dev>; Tue, 22 Dec 2026 08:57:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03DDF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GcCJu0zI
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso4058365e9.0
        for <v9fs@lists.linux.dev>; Tue, 22 Dec 2026 00:57:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797929859; x=1798534659; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d7vTMXl5+RLH4m3Rxb3PHxnol5HQ/ud0VSGa7ufFkxY=;
        b=GcCJu0zILKZjGd1gyebSUp28jK2MXQlPwgAVcW3kFRpmUQNyOSnyQGXdB80xEkXhK5
         jhED181jBvzMyCHyLhwPB3I+an1r7NFyGeRHvK+oZaPUDYCE8XiFYWHNMhD8kt8j3C72
         cgHdq3+yDsCNQy7rvjyTvm2Zg6mGv9EEJrm1drX4MWCXyJGx2tqdm2td//fCsxNfGyJC
         TtuSePbY+wFKrtietK+xMJdAAje6HNKcjc1LjfW2mIhqnEaELIM6ShdTflgGO3mlaOYf
         fuoJrb/O9nctLkLib+qQlIrpsiA8mvzl/PudvWadJ/kyXX0z9XNF2/ek6anfHzyskryu
         nP4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797929859; x=1798534659;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d7vTMXl5+RLH4m3Rxb3PHxnol5HQ/ud0VSGa7ufFkxY=;
        b=JItS2ApWOvG8AIIx4lZF2EQz2cL1ZDVXpHp0Y9Pqud2vXLdRSdNRhisfSRgIxiH0Iy
         Wbs/pML05PnuRbp6r5jpQDUuRtFCvKYekhJ6cty0ie93PKg+KuTj2D0g9wnQ8RplxFbn
         +gwBVmSNh0HY4/EIsM7xUQ1E29D83iaKO1FDOZmE3RUnJUGpE8Pjjx7yPIUWRwW+Owkh
         6VXqOti98BXKpOZrKr+i3yT94dRle0D2zIKmlt+Y8uPLJsCP1PDX7U+RAeb9L/pyhF2n
         PZLHt3J0Qxkjzu3l1oNmjjh9haybqb7PLg61+ka+twNaLawjKgEWS7ykKMX9XBrM/kuT
         w8CA==
X-Forwarded-Encrypted: i=1; AL+hErEikgZ7ajA/ieHffXh4ogh1CQ6AzwxvNsnMWvcYZ4Qk58xT1iDvnk0AR3U3cR31262avGkQ@lists.linux.dev
X-Gm-Message-State: AB4q+uGLTU6RmRyHJf2LL2rRbz4At+YOvf3mlcL/c7ofBt+5475wQajF
	FgDbrLio1fhaQvAzfd3jXkjscQctTL+7Mt2pSbAcCxtkbHJqS4Mp+Sd3
X-Gm-Gg: AZFdTZcBp5gy4gOVG7MgX7o26FpEfBRd6wtH0IDSOrVxTqw4QmtGB3i4SUacSV3zn7a
	SbPNoSEYQGWR2bMiwoqhlyj4IYoWluhUSu1wxHO9h16vTDCnwFiIriPQqbd1xksFrsjxhhBetLf
	iIK6Ob/TfgdGGWLtt1+lxVWkdaepn2aox2s0CiEiH+XHDzdn9dUcnCB+uWB6xBNaBcmVZaw0rxC
	wTYWWbV/Den76Y1MnFC8hxo1mFpIPSyAEYGpUueZj4LsQUcd8P+l1B2Jv4u6bGygv1JP3oskKfn
	RMmKLdHNL9+gxv8dR+UKHrgA1Q+NSAQYGJ5ksvIzt/HgZc9kpxvA89f/HEhnfy+BROTCWIpmpRg
	kfmVEZODm+CQHaUIm4yekrhYMaK4QJHpc2/f5eMBL7C1gS0XY40Xv0Q0bk7xqP5zKy8AfLLo7w9
	EibHEf3OP6m1yGWAK9gv8KfVLaeoAxmD3Ogu5LPM/TFmCtWgXGdx61IW87l3vKrdCSlQwDXeRfR
	iIK3JTODyKW4jCP2Oh54lEyhYjXMvmwMos2eKQnNYQmlJ7lySlLPBcUbv0B6CuHuFKMmdGod2UM
	qc5M4F7ENSyXPE16CWcuEU2tMyuMsXI8TyN3ozMABgxHfTy7AaapYBXu9RKSNp7asQKro3QiwzZ
	bCC3rGQmVlhrdmTtbyS/p5mqxxZRyut/JCg==
X-Received: by 2002:a05:600c:4684:b0:4bd:9135:5a95 with SMTP id 5b1f17b1804b1-4bdcf85c88dmr26399275e9.2.1797929859415;
        Tue, 22 Dec 2026 00:57:39 -0800 (PST)
Received: from MacBookPro.tailc5ff58.ts.net ([2001:16a4:13:60fb:f46a:92ce:2d9a:7e74])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm209992535e9.7.2026.12.22.00.57.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 00:57:39 -0800 (PST)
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
Subject: [PATCH 2/2] 9p/xen: don't read the grant references back from the shared page
Date: Tue, 22 Dec 2026 11:57:13 +0300
Message-ID: <20261222085713.34698-2-mohammed.saad.alquraini@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261222085713.34698-1-mohammed.saad.alquraini@gmail.com>
References: <20261222085713.34698-1-mohammed.saad.alquraini@gmail.com>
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

xen_9pfs_front_alloc_dataring() publishes the grant reference of each
data page to the backend in the shared intf page, and the frontend
reads them back from there: xen_9pfs_front_free() and the error path of
xen_9pfs_front_alloc_dataring() pass intf->ref[] to
gnttab_end_foreign_access(). The intf page is granted to the backend
with write access, so a malicious or buggy backend can replace the
references.

The frontend then ends grants that it does not own, which can revoke
access given elsewhere in the guest and put a reference on the grant
table free list twice. gnttab_end_foreign_access() does not check the
reference against the size of the grant table, so an out-of-range
value can make it read and write out of bounds. The data page grants
whose references were replaced are never ended, but free_pages_exact()
still frees the pages, so the backend keeps access to them after they
are returned to the page allocator.

Keep a private copy of the references in struct xen_9pfs_dataring and
use it to end the grants and to reset the entries afterwards.
xen_9pfs_front_init() caps the order at XEN_9PFS_RING_ORDER, so a
fixed-size array is enough.

Fixes: 71ebd71921e4 ("xen/9pfs: connect to the backend")
Cc: stable@kernel.org
Signed-off-by: Mohammed Alquraini <mohammed.saad.alquraini@gmail.com>
---
 net/9p/trans_xen.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/net/9p/trans_xen.c b/net/9p/trans_xen.c
index 9c02aab53584..91fc90355c6f 100644
--- a/net/9p/trans_xen.c
+++ b/net/9p/trans_xen.c
@@ -48,6 +48,8 @@ struct xen_9pfs_dataring {
 	struct xen_9pfs_data data;
 	wait_queue_head_t wq;
 	struct work_struct work;
+	/* intf->ref[] is backend-writable */
+	grant_ref_t refs[1 << XEN_9PFS_RING_ORDER];
 };
 
 /* One per 9pfs share */
@@ -304,9 +306,9 @@ static void xen_9pfs_front_free(struct xen_9pfs_front_priv *priv)
 			for (j = 0; j < (1 << ring->ring_order); j++) {
 				grant_ref_t ref;
 
-				ref = ring->intf->ref[j];
+				ref = ring->refs[j];
 				gnttab_end_foreign_access(ref, NULL);
-				ring->intf->ref[j] = INVALID_GRANT_REF;
+				ring->refs[j] = INVALID_GRANT_REF;
 			}
 			free_pages_exact(ring->data.in,
 					 1UL << (ring->ring_order +
@@ -380,6 +382,7 @@ static int xen_9pfs_front_alloc_dataring(struct xenbus_device *dev,
 		if (ret < 0)
 			goto out;
 		ring->intf->ref[i] = ret;
+		ring->refs[i] = ret;
 	}
 	ring->intf->ring_order = order;
 	ring->ring_order = order;
@@ -400,7 +403,7 @@ static int xen_9pfs_front_alloc_dataring(struct xenbus_device *dev,
 out:
 	if (bytes) {
 		for (i--; i >= 0; i--)
-			gnttab_end_foreign_access(ring->intf->ref[i], NULL);
+			gnttab_end_foreign_access(ring->refs[i], NULL);
 		free_pages_exact(bytes, 1UL << (order + XEN_PAGE_SHIFT));
 		ring->data.in = NULL;
 		ring->data.out = NULL;
-- 
2.50.1 (Apple Git-155)

