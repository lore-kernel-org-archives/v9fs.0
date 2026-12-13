Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797143779;
	b=YY6E+0vMjv6tuz5cbAafjYclrdxi5dbpEqdfppn/iPnoTAywzbo/23Oa1Y72HDGueT41
	 Ikgv3t5/V8DhVD2BpYZS1eAIqxjXCIkD8FEKL4Zny+QQQkR39a9/k3ZWaM6+gETJ1XKQe
	 JbRcAh8azenrqEjahm403WNLF77VlJOJan9zNS2uPGmByyXq+uyA8TCtKnugqThmKFkbT
	 6pboIj04L6GbvqgNcjyZXwiLelbRqBCuh4cl3CnuoKryVKuvLt538PbjXetCxHX2QnqM3
	 ckRrnerJUHbC4Kpc5CQvfOxhP4ZcCnPIK5hF4gvDKYX5RCIIiBhj3vs2+FHHUKrFi7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797143779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xKMzvTgMqXdTV3FFOR+sI86hyAqdfZPtxgko+EV+gyQ=;
	b=DPNI9KLnGJjop67Qox04rk7Y9MyF6VXDTSc15bUsQ5sCYd0/Scqtq7XHeQCfVTpByRZI
	 y6dOjySAS1oIX8jaPWkrfvhNX8S9uzkJniCXmnnNQ29M1ZhgvxEtSn8asfBwCffymIru8
	 CMZL4KnYVgurdBevYZLiE1/O7++PtrsqO0z6I5gntk3u1opn607Yqw1oo2U5QCafttDdN
	 aVdw1/nlfgROWxs77BPYzMbTVWAvlt/gjUxbAcTpk3mlvdyjRm7o9dcUkG6sbT0qBHyKG
	 /N9YK6PCP7Wbl8E2UzN4RQm8k+Qy42G1q2fz4PMBQEneTek8X7PwlSrGvP79aGsc6ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=luPlSsqd;
	arc=none smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7D49606A31D
	for <v9fs@lists.linux.dev>; Sun, 13 Dec 2026 06:36:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7D49606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=luPlSsqd
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-4cde045b023so1914787fac.2
        for <v9fs@lists.linux.dev>; Sat, 12 Dec 2026 22:36:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797143776; x=1797748576; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xKMzvTgMqXdTV3FFOR+sI86hyAqdfZPtxgko+EV+gyQ=;
        b=luPlSsqdeFI4CFpisbUCs+1z8BzZ54HfmsRUAqjrF01hEVajoybcBzbLNAXfOg4OWm
         F25OPwoh/02Tq+4OmGcwnAhZCaZK9uCaVJ6tWJac8gxntTfXV7dW8w4UD9607VlG4jzD
         omn7buEeI+Yj2JlO/SSmrKEiMMh0aAJ5gw0LchIfmLp9+sTurWW/quQX+vuJgW0aYlvb
         OkOJFOAUg4p+PSUOOz0eA3Haj2nj5YF5+Jf23BACTth0Fr6BCIfuVg7zqaOAikUgqjhn
         dcqr6Yo3bgF6YRFO4bp1OnX+jpcJbhMcTqmWR5Z0mcyDNt9xCALxXlhSdEpdFvhJpIwH
         XrMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797143776; x=1797748576;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xKMzvTgMqXdTV3FFOR+sI86hyAqdfZPtxgko+EV+gyQ=;
        b=jme2PaxkrJvcnB1rcj/Mht+kKa5AFY/P20nbOmTaMxXlurxRjYrdRtnbQw0my474k5
         1Z1xTjUC/w1+vqmOOrp4BLEMzPwkR4BMsPYPJPUlnVFrxEO/0K9Gzm+f9cDLdsdquu3/
         SNZ81IKAdmxugTgTGBfYDD6/8nTXiDNw5mExdOVtFvGamuVdbu+R5kCEXxiYZxXLHtEd
         1CTUBxwOR7xrRbNcYhfGOQTeeHbA5IW225gO6IqxJj66beU9uC35xvh+9IS14FPkf7KV
         /Uc+dGqee4NMVyrIxibTkJGcz3ZmnQnVw632dIA5EFW2Xj5/EguCTlVo4qPCBayBK7SE
         mPGg==
X-Forwarded-Encrypted: i=1; AL+hErGK6XU/XgsddUVTbuBGc1jAHipA79iH08N0pW2o5RvjhSk8EC5CvUDJilbGLycTMCJrVXNU@lists.linux.dev
X-Gm-Message-State: AB4q+uE2JjnyUtdufj0wZL+R+TBNM5Br/eRk3Lva6I7i4zUVwxZk/bth
	/Yx506PVBPiwhG5HaSstWirWR/khzci5s16ifTb0SqqyCDBFl1DTufoK
X-Gm-Gg: AZFdTZd+jvr3rYTQpN124cMJCUUpg4nZtrWc9Uk5GPS6l5xHSv84UHNAGwZbURwSFRP
	TcG2adunhRuwUs7rnSn6WdXhw6uA+Q0o4qFgj4o5ehgIr4uE+XvqmT5BB9xEzrzFLm50FCOezkc
	vfOvj6Za2cy+npJ8WuUwwYNMTSi+eKopCvRuQS85av2hzy00XTgyG/RXdm2Mkvd+Lz0nkGFfLYv
	ghu9jOVe5JfD9c9hudhq6JMAiUQkUPXFfzbGpSJ8QIZO1hBRNLT5TLKxnHp2LE4LCRi0MWOUTkg
	ttGqFrYLY7UzvCQAooL6eNhjt/m3Gz8oYzoqS/jgtOuyVQ4+7/j8JkRYqe/i4gr3Yvx5y7GZ5KC
	ltM/lH5oGbfDIFIWBVRr81svYbzGNkra45F02vY/RmvVdZRtyV10O3z526ZKfhqOvHz3NKzoxiG
	d8nBJNYREjPPkau0z1rGTdcQZrp7AfNki9JEuHIVA2peRaHodfsPTXuQ+U+kUkC2BYhXm//vmXA
	OV+ZaPbhRbe8FmaC1HBeAby4x/DgLhNOHTq8Hsdw5XGDQDKX5S23R4zU9qsetz9J/DsCkV3fAtW
	tLvMvi8eFva3PnUkwGq6SJgPYe3KQImwaFmzx237zHqwp9GER6B1Jy7qTm2Lpoy2KnO8Ae0nAcL
	Tyvne8uIl8qbd5CAoCAv+NzCAbedbwr+cnuc87rA2TbtJQlfkDEnpqE6OxKCNaxFB/4A=
X-Received: by 2002:a05:6871:72c:b0:4ad:8d9f:98a3 with SMTP id 586e51a60fabf-4fef48b0f8bmr2796013fac.35.1797143776629;
        Sat, 12 Dec 2026 22:36:16 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5c26ffebsm2041304fac.17.2026.12.12.22.36.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:36:15 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Eric Van Hensbergen <ericvh@kernel.org>,
	Latchesar Ionkov <lucho@ionkov.net>,
	Dominique Martinet <asmadeus@codewreck.org>
Cc: Christian Schoenebeck <linux_oss@crudebyte.com>,
	v9fs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] 9p/xen: don't trust the ring order and data grant refs from the backend
Date: Sun, 13 Dec 2026 06:36:11 +0000
Message-ID: <20261213063613.1523581-2-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The data interface page is granted to the backend writable, and the
frontend keeps the ring order and the data grant refs only in that page.
The data path sizes the rings from intf->ring_order, and teardown reads
both back to end the data grants and to free the data pages.  A
malicious backend can rewrite them, so the frontend copies past the data
rings, ends other grants, or frees pages the backend can still map.

Keep private copies of the order and the refs, and use those instead.

Fixes: 71ebd71921e4 ("xen/9pfs: connect to the backend")
Fixes: 36f9967531da ("9p/xen: increase XEN_9PFS_RING_ORDER")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped me write this patch and the reproduction test, and run the test.

Tested on 09a36f3815fa (v7.4-rc6), as an HVM guest under QEMU's KVM Xen
emulation, with a local test-only 9pfs backend. Right after connecting,
it rewrites the data interface pages. When the frontend has closed, it
maps the original data grants that still map and writes a marker
("XEN9PFS-TEST-STALE-WRITE") into them. Unbinding 9pfs-0 without this
patch, with ref[] rewritten (3/3): all 32 data grants could still be
mapped after the frontend freed the pages, and the marker landed in a
page that had been reused as a page table:

  bad pud 2d534650394e4558.
  Oops: general protection fault, probably for non-canonical address 0xe8aa852a4ae5a8b8
  RIP: 0010:__zap_vma_range+0x32f/0x2f50

(0x2d534650394e4558 is "XEN9PFS-"). With ring_order + 1 and DEBUG_VM (3/3):

  page dumped because: VM_BUG_ON_PAGE(page_ref_count(page) == 0)
  kernel BUG at include/linux/mm.h:1990!
   free_pages_exact+0xd8/0x150
   xen_9pfs_front_free+0x2bc/0x440

With it, no grant could be mapped and nothing was reported (3/3 each).
I did not test the data path. pvcalls-front had the same problem; I sent
"xen/pvcalls: don't trust data grant refs and ring order from the
backend" for it. This only matters if the backend is not trusted.

 net/9p/trans_xen.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/net/9p/trans_xen.c b/net/9p/trans_xen.c
index 690d941236b6..11e96f620c17 100644
--- a/net/9p/trans_xen.c
+++ b/net/9p/trans_xen.c
@@ -22,7 +22,7 @@
 
 #define XEN_9PFS_NUM_RINGS 2
 #define XEN_9PFS_RING_ORDER 9
-#define XEN_9PFS_RING_SIZE(ring)  XEN_FLEX_RING_SIZE(ring->intf->ring_order)
+#define XEN_9PFS_RING_SIZE(ring)  XEN_FLEX_RING_SIZE((ring)->order)
 
 struct xen_9pfs_header {
 	uint32_t size;
@@ -38,6 +38,9 @@ struct xen_9pfs_dataring {
 
 	struct xen_9pfs_data_intf *intf;
 	grant_ref_t ref;
+	/* The backend can write intf->ring_order and intf->ref[]: keep copies */
+	unsigned int order;
+	grant_ref_t data_refs[1 << XEN_9PFS_RING_ORDER];
 	int evtchn;
 	int irq;
 	/* protect a ring from concurrent accesses */
@@ -299,16 +302,15 @@ static void xen_9pfs_front_free(struct xen_9pfs_front_priv *priv)
 		cancel_work_sync(&ring->work);
 
 		if (ring->data.in) {
-			for (j = 0; j < (1 << ring->intf->ring_order); j++) {
+			for (j = 0; j < (1 << ring->order); j++) {
 				grant_ref_t ref;
 
-				ref = ring->intf->ref[j];
+				ref = ring->data_refs[j];
 				gnttab_end_foreign_access(ref, NULL);
 				ring->intf->ref[j] = INVALID_GRANT_REF;
 			}
 			free_pages_exact(ring->data.in,
-					 1UL << (ring->intf->ring_order +
-						 XEN_PAGE_SHIFT));
+					 1UL << (ring->order + XEN_PAGE_SHIFT));
 			ring->data.in = NULL;
 			ring->data.out = NULL;
 		}
@@ -377,8 +379,10 @@ static int xen_9pfs_front_alloc_dataring(struct xenbus_device *dev,
 				dev->otherend_id, virt_to_gfn(bytes) + i, 0);
 		if (ret < 0)
 			goto out;
+		ring->data_refs[i] = ret;
 		ring->intf->ref[i] = ret;
 	}
+	ring->order = order;
 	ring->intf->ring_order = order;
 	ring->data.in = bytes;
 	ring->data.out = bytes + XEN_FLEX_RING_SIZE(order);
@@ -397,7 +401,7 @@ static int xen_9pfs_front_alloc_dataring(struct xenbus_device *dev,
 out:
 	if (bytes) {
 		for (i--; i >= 0; i--)
-			gnttab_end_foreign_access(ring->intf->ref[i], NULL);
+			gnttab_end_foreign_access(ring->data_refs[i], NULL);
 		free_pages_exact(bytes, 1UL << (order + XEN_PAGE_SHIFT));
 		ring->data.in = NULL;
 		ring->data.out = NULL;

base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
prerequisite-patch-id: 640a8ecb80e9f0b97e932e872245fe9c16bbfc40
prerequisite-patch-id: 016f14204e4b6b3f4aaa0d3f4085e271ad7c133d
prerequisite-patch-id: 139db41572727219f1a4125ee6e454da0865b04a
prerequisite-patch-id: 065a07a3e95732911c550f9ab6c82c5311d70c59
prerequisite-patch-id: 63286b55245224b98eaddbda1b200ffb0fa7c491
-- 
2.56.1

