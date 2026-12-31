Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798731693;
	b=pcVafZOMJpbfNeEjw61hJohxJZ1CpZpKKEqim9lhQ4Q4DDtMNXmmMFmr7MztUnA6tg9v
	 yL/jJg1Zxw3kh+9s2kdYw/LeyA5Kkzf6qIzatK59uBxluHnYAELgY3XzD3DzZ0hGmGcdT
	 x4OIwtQJ3wxhQjO162G5xI2/L5FTLuJp2jEWEaX0Tqpsm1LxtHsEA0lGKEmwy+AV2j2F8
	 c74Nnw8R3ZeKN19dWEZPq4FIxW3yIN85SsGYXgD8RybC+ZvaC90RZ2apDHaCO66Xme9t3
	 FmvpIA7v9KtP/bAxBPtL0V1Q9omplmhWTpl8x3UmauUIIDuQa4KqoLOjQZqy7zg97Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798731693;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fiDFLOEuZeUNlnszicoVbDY0JhN61khM0p5akHleN/8=;
	b=LWlzPVT5UVWcqksZEc7gP8QEx6Ml0c9gX0virRXpM0ZqlbLsBUI9OAF3972LKDpt7Ao6
	 oAC4o4nSxZcDUJzEdaPmQJBv4fwuhiL1i2l7xDB91Iunpk5Y+n52Hk8htYZOv2OuYdP7C
	 ut77TiAEUXsVxQ4IEvbS3tgvMXQuJJmSu9rUfGU8mML+V1ks4TEX/Ph0CcJar7cOLIcI5
	 KcFZ+Y6x5AFDAi90HClTKhQZQL7MBMMVRvjOx7aAqFD2H55bysiAQA+evG+bvYJ8XCWrX
	 Hxsxgvu/OKlJX/DgpFr9IIvX20sQKH6eKBUKdOysvGavlYJh/qogxPnoisNDLsWYyLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=Is3OMkwG;
	arc=none smtp.remote-ip=91.218.175.111
Received: from out-111.mta0.migadu.com (out-111.mta0.migadu.com [91.218.175.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DC5F606A31F
	for <v9fs@lists.linux.dev>; Thu, 31 Dec 2026 15:41:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DC5F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=Is3OMkwG
X-Envelope-To: v9fs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=40qBRh/LH4hLlWB013cb+6lCD4iTDEALWKMXP9D7asQ=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798731690; v=1; x=1799336490;
 b=Is3OMkwGKp1ONiqFO8R0sDhL0QKLEyyS0oAY2zsS3X7/9q/CnucS+Cn7Q89ssMvLhxlVsHbd
 hpYGFTNphQkH2N0z8ZsgI2EF1PxnUZ5M+QC29JIUEZ99BW8Y6Xq1l/RGE2TBojkyzU6CEMcUonk
 4anmPg0PFcv0gqe6SKxlOimewjtDWT7ljELKaHSuitTMIz+juTtRtX7EgrbBIAXk1aL0IShnhuH
 9zhUiqhq8k+aY6SG0Q+YTIkOy3P8TjUDhuNmZzaZNN1pZMQ1cOTXZHhwzZYcr1+BBE093V7iZVC
 hvzrmQ2NUVw6em317zF/P9DdGNXjlKrit1qm/cNNX1r1Q==
X-Envelope-To: v9fs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 191d7078b3ec11fc;
	Thu, 31 Dec 2026 15:41:30 +0000
X-Mizu-Trace-ID: 191d7078b3ec11fc
X-Migadu-Flow: FLOW_OUT
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
To: ericvh@kernel.org,
	lucho@ionkov.net,
	asmadeus@codewreck.org,
	linux_oss@crudebyte.com
Cc: v9fs@lists.linux.dev,
	chenxiaosong@chenxiaosong.com,
	ChenXiaoSong <chenxiaosong@kylinos.cn>
Subject: [PATCH v2 1/1] net/9p: batch bvec pages in zero-copy reads and writes
Date: Thu, 31 Dec 2026 15:41:09 +0000
Message-ID: <20261231154109.1750431-2-chenxiaosong@chenxiaosong.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231154109.1750431-1-chenxiaosong@chenxiaosong.com>
References: <20261231154109.1750431-1-chenxiaosong@chenxiaosong.com>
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

From: ChenXiaoSong <chenxiaosong@kylinos.cn>

Netfs builds one bvec per user page for unbuffered I/O.
iov_iter_get_pages_alloc2() stops at the first bvec, forcing one
synchronous RPC per page.

Use iov_iter_extract_pages() to batch multiple pages in one RPC.
Netfs keeps the pages pinned, so no extra page references are needed.

Memory Savings:

  Request                         Before (B)  After (B)  Reduction
  Headers per 128 KiB read/write  262,144     8,192      96.88%

  Each RPC allocates two 4 KiB header buffers.  The 9p request
  trace showed 32 RPCs before and one after in each direction.

Key Test Steps:

  # QEMU local export tagged 9p, guest CPU 1, aligned buffers
  opts=trans=virtio,version=9p2000.L,cache=none,msize=131096
  mount -t 9p 9p /mnt -o "$opts"
  mkdir -p /mnt/io-bench
  # Prepopulate 64 MiB. Write, then read, then compare the data.
  # Use 16 MiB for 4 KiB blocks and 64 MiB for larger blocks.
  C program: int fd = open("/mnt/io-bench/data", O_CREAT | O_RDWR, 0600);
             pwrite(fd, src + off, bs, off);
             pread(fd, dst + off, bs, off);
             close(fd);
  umount /mnt

Test Results (QEMU, 4 vCPUs):

  Operation  Block    Before (MiB/s)  After (MiB/s)  Gain
  Write      4 KiB    90.12           106.47         18.14%
  Read       4 KiB    90.45           111.20         22.95%
  Write      128 KiB  122.38          1,809.09       1378.27%
  Read       128 KiB  123.09          2,088.64       1596.80%
  Write      1 MiB    121.45          2,022.31       1565.11%
  Read       1 MiB    123.48          2,229.39       1705.40%

Signed-off-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
---
 net/9p/trans_virtio.c | 30 +++++++++++++++++++++++++++---
 1 file changed, 27 insertions(+), 3 deletions(-)

diff --git a/net/9p/trans_virtio.c b/net/9p/trans_virtio.c
index 9fa63e3ebf67..7fe51853ac78 100644
--- a/net/9p/trans_virtio.c
+++ b/net/9p/trans_virtio.c
@@ -308,7 +308,7 @@ p9_virtio_request(struct p9_client *client, struct p9_req_t *req)
 static int p9_get_mapped_pages(struct virtio_chan *chan,
 			       struct page ***pages,
 			       struct iov_iter *data,
-			       int count,
+			       int count, unsigned int hdr_sgs,
 			       size_t *offs,
 			       int *need_drop)
 {
@@ -318,6 +318,23 @@ static int p9_get_mapped_pages(struct virtio_chan *chan,
 	if (!iov_iter_count(data))
 		return 0;
 
+	/*
+	 * Netfs builds a bvec per user page and keeps the pages pinned
+	 * until I/O completes.  Extract a whole run of pages for the RPC
+	 * instead of stopping at the first bvec.
+	 */
+	if (iov_iter_is_bvec(data)) {
+		unsigned int max_sgs = min(virtqueue_get_vring_size(chan->vq),
+					   VIRTQUEUE_NUM);
+
+		if (max_sgs <= hdr_sgs)
+			return -EMSGSIZE;
+
+		*need_drop = 0;
+		return iov_iter_extract_pages(data, pages, count,
+					      max_sgs - hdr_sgs, 0, offs);
+	}
+
 	if (!iov_iter_is_kvec(data)) {
 		int n;
 		/*
@@ -427,16 +444,23 @@ p9_virtio_zc_request(struct p9_client *client, struct p9_req_t *req,
 	struct page **in_pages = NULL, **out_pages = NULL;
 	struct virtio_chan *chan = client->trans;
 	struct scatterlist *sgs[4];
+	unsigned int hdr_sgs;
 	size_t offs = 0;
 	int need_drop = 0;
 	int kicked = 0;
 
 	p9_debug(P9_DEBUG_TRANS, "virtio request\n");
 
+	/* pack_sg_list() splits each header at page boundaries. */
+	hdr_sgs = DIV_ROUND_UP(offset_in_page(req->tc.sdata) + req->tc.size,
+			       PAGE_SIZE);
+	hdr_sgs += DIV_ROUND_UP(offset_in_page(req->rc.sdata) + in_hdr_len,
+				PAGE_SIZE);
+
 	if (uodata) {
 		__le32 sz;
 		int n = p9_get_mapped_pages(chan, &out_pages, uodata,
-					    outlen, &offs, &need_drop);
+					    outlen, hdr_sgs, &offs, &need_drop);
 		if (n < 0) {
 			err = n;
 			goto err_out;
@@ -455,7 +479,7 @@ p9_virtio_zc_request(struct p9_client *client, struct p9_req_t *req,
 		memcpy(&req->tc.sdata[0], &sz, sizeof(sz));
 	} else if (uidata) {
 		int n = p9_get_mapped_pages(chan, &in_pages, uidata,
-					    inlen, &offs, &need_drop);
+					    inlen, hdr_sgs, &offs, &need_drop);
 		if (n < 0) {
 			err = n;
 			goto err_out;
-- 
2.56.1

