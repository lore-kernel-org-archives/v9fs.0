Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728000;
	b=IAxGk0aGep+4l9EMCsbZeVygx5ksOzSEdfeNRbJvsBhVmjKfgo+OK9iCHT1d480WRGtL
	 JlnitVBhrwhhiNRxltWoZGOUJcCMi21mBF8YkUSeAvqMzcgHpp8oK9TIb16fnFwrL1zeY
	 FhauN85INoP1FxklYO9THLMJ2+qp+eER2t6Fnk9wdtnbRyY8Ui9xBdMoDVE/Cn+5GZLDP
	 isCOQs7MLjXLOqANXBzhQv3oZqPHZU6eXZaiMw3aQJkcI46GU0W40IrX9V8f+nwJW3eQm
	 v+l3rJ+aRABBPFSeOKhMpBJopROK2LvDyjKaA38HaRstBhqu3MY3dJLZFhvj6/E6j3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728000;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=MH48+iMCEAvf2sfOrBmuVtaTQzOTGSHcllPWDzDdrug=;
	b=Y5vS3OcyL5xQygGjYb+Q8w8yL1z5mgmJuR6z2VDbRXkSAKGYt3uhtncx6OVdDiJl09tW
	 uMh5hC3rk5Oof7vZDpme1cKcLJFFj9pzmXkeiyqRRz5cKP2dyxXtX3yXXsy30lFaTy6Oi
	 XwK3pkRr36smFBhsQgOsem3/5qT7r95HrGfJ4UucUd3q//8APFmACyV3xoUbwlnuBxtYb
	 SMM7EWXtIHG4opI2diAndF/6DeqtjkO12lUdRlOEcaFEXHbc+jo5Ihfr3yv9Gx/YD3tUO
	 30jFO8x2xdBM9fmsj/tkdI8GpuY7EEOAbcxAszHimU8a5h0u8tYn0vZ59nGf5NiS8hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=otIEhUsA;
	arc=none smtp.remote-ip=95.215.58.72
Received: from out-72.mta1.migadu.com (out-72.mta1.migadu.com [95.215.58.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66226606A31F
	for <v9fs@lists.linux.dev>; Thu, 31 Dec 2026 14:39:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66226606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=otIEhUsA
X-Envelope-To: v9fs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=x5MCiPnUaaOC20xFbYQ5vZFCvaACmLQpbfmrCwOveWk=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798727995; v=1; x=1799332795;
 b=otIEhUsA9NJO2xeE9zbS+jZ1tJBCjtRLSEPSoHB5EfMzN2JE9LBhBGup6HN3JF0xlyVkcyAH
 TVduivDxsgIxqCONNJhHeHa5Z+ha5EcUYrsgSv/Rclt+QiaYB95BLqFOVMkCDR8C6l7r/+ljdpK
 LGay7IIRgOLVlELGqSXxZzEZY8LncIouvvCMlof1AwGwTBTyV/cfb3x9v5QNT+oirJF81228MIL
 uOsAY4UUOyIQ6b9nGZRySusp/bRHu6IkeHAwZFxVuLZA2SjZIPv1HgJ4nBb+ps+A3s9p91gC6xH
 avyGcbxPSLIl7EY2Tyv5NRAk4fgwYkZ8hjpsXeKjqnHcA==
X-Envelope-To: v9fs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 7f25d322d2d8b8f3;
	Thu, 31 Dec 2026 14:39:54 +0000
X-Mizu-Trace-ID: 7f25d322d2d8b8f3
X-Migadu-Flow: FLOW_OUT
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
To: ericvh@kernel.org,
	lucho@ionkov.net,
	asmadeus@codewreck.org,
	linux_oss@crudebyte.com
Cc: v9fs@lists.linux.dev,
	chenxiaosong@chenxiaosong.com,
	ChenXiaoSong <chenxiaosong@kylinos.cn>
Subject: [PATCH] net/9p: batch bvec pages in zero-copy reads and writes
Date: Thu, 31 Dec 2026 14:39:42 +0000
Message-ID: <20261231143942.1734706-1-chenxiaosong@chenxiaosong.com>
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
  Write      4 KiB    74.78           78.26          4.65%
  Read       4 KiB    77.65           79.33          2.16%
  Write      128 KiB  81.10           1,499.69       1749.17%
  Read       128 KiB  81.87           1,584.09       1834.84%
  Write      1 MiB    83.72           1,525.13       1721.80%
  Read       1 MiB    82.10           1,606.67       1856.87%
---
 net/9p/trans_virtio.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/net/9p/trans_virtio.c b/net/9p/trans_virtio.c
index 9fa63e3ebf67..816afa9ed324 100644
--- a/net/9p/trans_virtio.c
+++ b/net/9p/trans_virtio.c
@@ -318,6 +318,17 @@ static int p9_get_mapped_pages(struct virtio_chan *chan,
 	if (!iov_iter_count(data))
 		return 0;
 
+	/*
+	 * Netfs builds a bvec per user page and keeps the pages pinned
+	 * until I/O completes.  Extract a whole run of pages for the RPC
+	 * instead of stopping at the first bvec.
+	 */
+	if (iov_iter_is_bvec(data)) {
+		*need_drop = 0;
+		return iov_iter_extract_pages(data, pages, count,
+					      VIRTQUEUE_NUM - 2, 0, offs);
+	}
+
 	if (!iov_iter_is_kvec(data)) {
 		int n;
 		/*
-- 
2.56.1

